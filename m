From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.tz: disable tests on darwin
Date: Mon, 13 Feb 2023 10:27:12 +0000
Message-ID: <216144.patch.0261a3f205ef@nixpkgs.nixlore.dev>
In-Reply-To: <216144@nixpkgs.nixlore.dev>
References: <216144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216144/commits/0261a3f205eff726a136132db9829b20f313e030
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 2ea7f41ed79f..1586dd57266a 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -321,4 +321,7 @@ self: super: ({
   # same
   # https://hydra.nixos.org/build/174540882/nixlog/9
   jacinda = dontCheck super.jacinda;
+
+  # "resource exhausted (Too many open files)' (after 100 tests)"
+  tz = dontCheck super.tz;
 })
