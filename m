From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: from 0.21 -> 0.23
Date: Wed, 01 Jun 2022 23:42:23 +0000
Message-ID: <167826.r992790564@nixpkgs.nixlore.dev>
In-Reply-To: <167826@nixpkgs.nixlore.dev>
References: <167826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167826#pullrequestreview-992790564
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This does not build, or rather builds by mistake: while the version was bumped, the hash was not, so Nix will blindly use the sources for the old version if those happen to be in the store. Bumping the hash, as in

```diff
diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
index db39b359136..180bf884d36 100644
--- a/pkgs/development/libraries/libiio/default.nix
+++ b/pkgs/development/libraries/libiio/default.nix
@@ -22,3 +22,3 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
-    sha256 = "0psw67mzysdb8fkh8xpcwicm7z94k8plkcc8ymxyvl6inshq0mc7";
+    sha256 = "0awny9zb43dcnxa5jpxay2zxswydblnbn4x6vi5mlw1r48pzhjf8";
   };
```

will reveal that a Nixpkgs-specific patch no longer applies to the new version (for silly reasons, but still) and needs adjustment, among other problems.

FD: I’m now investigating bumping the `libiio` version for the purposes of https://github.com/NixOS/nixpkgs/pull/172150.
