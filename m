From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Sat, 29 Jul 2023 17:53:25 +0000
Message-ID: <245365.c1656806031@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1656806031
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the `http: invalid Host header` today when I was trying to use Docker to build some images and run some containers.

In https://github.com/moby/moby/pull/45942 it was mentioned that the issue pops up due to some changes in how host headers are handled since Go v1.19+.

My temporary workaround was to build docker with a golang version < v1.19 by setting `virtualization.docker.package` to use Docker which I overrode to build with Go v1.18.
```diff
modified   virt.nix
@@ -25,6 +25,9 @@
   virtualisation = {
     docker = {
       enable = true;
+      package = pkgs.docker.override {
+        buildGoPackage = pkgs.buildGo118Package;
+      };
       daemon.settings = {
         features = {
           buildkit = true;
```
