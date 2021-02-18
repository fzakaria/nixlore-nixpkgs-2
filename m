From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bind: add required config to test
Date: Thu, 18 Feb 2021 20:40:17 +0000
Message-ID: <113645.patch.6b873ae4da48@nixpkgs.nixlore.dev>
In-Reply-To: <113645@nixpkgs.nixlore.dev>
References: <113645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113645/commits/6b873ae4da482019dd32ed05d89c2b29c5da6120
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/bind.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 09917b15a8e0..7234f56a1c3a 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -6,6 +6,7 @@ import ./make-test-python.nix {
     services.bind.extraOptions = "empty-zones-enable no;";
     services.bind.zones = lib.singleton {
       name = ".";
+      master = true;
       file = pkgs.writeText "root.zone" ''
         $TTL 3600
         . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
