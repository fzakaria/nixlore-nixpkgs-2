From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkerd_edge: 21.10.3 -> 22.1.4
Date: Sun, 30 Jan 2022 10:51:23 +0000
Message-ID: <156852.c1025116924@nixpkgs.nixlore.dev>
In-Reply-To: <156852@nixpkgs.nixlore.dev>
References: <156852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156852#issuecomment-1025116924
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be easier to just switch both over rather than overriding and needing the inherit?

```diff
diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
index 7722a7109c2..c10d4275ae4 100644
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ b/pkgs/applications/networking/cluster/linkerd/generic.nix
@@ -1,8 +1,8 @@
-{ lib, fetchFromGitHub, buildGoModule, installShellFiles }:
+{ lib, fetchFromGitHub, buildGo117Module, installShellFiles }:
 
 { channel, version, sha256, vendorSha256 }:
 
-buildGoModule rec {
+buildGo117Module rec {
   pname = "linkerd-${channel}";
   inherit version vendorSha256;
 
```
