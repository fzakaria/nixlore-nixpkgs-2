From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Fri, 10 Nov 2023 00:54:28 +0000
Message-ID: <240800.c1804906922@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#issuecomment-1804906922
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is sufficient to get tpm2-tss to look at /etc, although I haven't got time to do the nixos module:
```diff
Author: Gary Guo <gary@garyguo.net>
Date:   Fri Nov 10 00:29:04 2023 +0000

    tpm2-tss: use unprefixed path for default config

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 628f32a91c69..45abfd9b99ee 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
     patchShebangs script
     substituteInPlace src/tss2-tcti/tctildr-dl.c \
       --replace '@PREFIX@' $out/lib/
+    substituteInPlace src/tss2-fapi/ifapi_config.c \
+      --replace 'SYSCONFDIR ' "/etc"
     substituteInPlace ./test/unit/tctildr-dl.c \
       --replace '@PREFIX@' $out/lib
     substituteInPlace ./bootstrap \
```
