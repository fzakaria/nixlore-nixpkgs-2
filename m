From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.validation-selective: Jailbreak for selective 0.5
Date: Tue, 08 Mar 2022 11:13:29 +0000
Message-ID: <163303.patch.c269f8e79bc8@nixpkgs.nixlore.dev>
In-Reply-To: <163303@nixpkgs.nixlore.dev>
References: <163303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163303/commits/c269f8e79bc8bedce4d69814ff198b9b79cd2ba6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8400e79c7e8e..7c77a12e30c9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2322,6 +2322,9 @@ self: super: {
     ./patches/regex-compat-tdfa-ghc-9.0.patch
   ] super.regex-compat-tdfa;
 
+  # https://github.com/kowainik/validation-selective/issues/64
+  validation-selective = doJailbreak super.validation-selective;
+
   # aws upstream seems to lack the necessary maintenance at the moment, luckily
   # Joey Hess seems to have already looked into building git-annex with aeson 2.0
   # https://github.com/aristidb/aws/issues/275
