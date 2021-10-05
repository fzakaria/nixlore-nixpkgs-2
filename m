From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/79] nixos/container-migration: actually move state of containers
Date: Tue, 05 Oct 2021 19:47:01 +0000
Message-ID: <140669.patch.40a81529076d@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/40a81529076d93e3d52b9bd42511d59f3e2fac06
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/container-migration.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/container-migration.nix b/nixos/tests/container-migration.nix
index fe121c9bc98c..39e42300d638 100644
--- a/nixos/tests/container-migration.nix
+++ b/nixos/tests/container-migration.nix
@@ -201,7 +201,7 @@ in {
         legacy.wait_until_unit_stops("container@test2")
 
         legacy.succeed("mkdir -p /var/lib/machines")
-        legacy.succeed("cp -r /var/lib/containers/{test1,test2} /var/lib/machines")
+        legacy.succeed("mv /var/lib/containers/{test1,test2} /var/lib/machines")
         legacy.succeed("test -e /var/lib/machines/test1")
         legacy.succeed("test -e /var/lib/machines/test2")
 
