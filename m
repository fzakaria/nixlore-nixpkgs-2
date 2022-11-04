From: "mangoiv" <mail@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/system/boot/stage-1.nix: add documentation for moved secrets in past system generations
Date: Fri, 04 Nov 2022 12:00:41 +0000
Message-ID: <199515.patch.73f666a20446@nixpkgs.nixlore.dev>
In-Reply-To: <199515@nixpkgs.nixlore.dev>
References: <199515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199515/commits/73f666a2044602d00c65a10d50a4906661155bba
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/stage-1.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 28c76fb169f1..ce58d8de8a00 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -640,6 +640,11 @@ in
             path the secret should have inside the initrd, the value
             is the path it should be copied from (or null for the same
             path inside and out).
+
+            Note that `nixos-rebuild switch` will generate the initrd
+            also for past generations, so if secrets are moved or deleted
+            you will also have to garbage collect the generations that
+            use those secrets.
           '';
         example = literalExpression
           ''
