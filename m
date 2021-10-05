From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/79] nixos/tests/containers-next: fix test
Date: Tue, 05 Oct 2021 19:47:34 +0000
Message-ID: <140669.patch.4f4c56d2f13c@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/4f4c56d2f13c8b2ecb07d48d2d4552f7542412c5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`allow-query { any; }` was removed in f5b754881dd9b8554e313fcbca6dc5885b63a994
which we implicitly depended on here.
---
 nixos/tests/containers-next/basic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/containers-next/basic.nix b/nixos/tests/containers-next/basic.nix
index 0ed382541573..7da6429be029 100644
--- a/nixos/tests/containers-next/basic.nix
+++ b/nixos/tests/containers-next/basic.nix
@@ -45,6 +45,7 @@ in {
       zones = [
         { name = ".";
           master = true;
+          extraConfig = "allow-query { any; };";
           file = pkgs.writeText "root.zone" ''
             $TTL 3600
             . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
