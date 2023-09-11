From: "Viktor Kronvall" <viktor.kronvall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-tools: don't mount /proc into `proot`
Date: Mon, 11 Sep 2023 07:05:48 +0000
Message-ID: <254517.patch.9410716a8165@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517/commits/9410716a81653fae4bc9a7e98133268ce1a427e5
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mounting /proc causes `tar` to fail with permission denied on
multiple paths. Not mounting the directory makes the build not
error. I don't know what the consequences of this is.
---
 pkgs/build-support/docker/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 9f57804e957d..b61b731e0446 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -889,7 +889,6 @@ rec {
         contentsList = if builtins.isList contents then contents else [ contents ];
         bind-paths = builtins.toString (builtins.map (path: "--bind=${path}:${path}!") [
           "/dev/"
-          "/proc/"
           "/sys/"
           "${builtins.storeDir}/"
           "$out/layer.tar"
