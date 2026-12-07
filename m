From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitMinimal: build without gettext
Date: Mon, 07 Dec 2026 09:01:52 +0000
Message-ID: <598661.patch.a2901970049c@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661/commits/a2901970049c5a7269d9fa1619f874ee41b4c749
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207090152.IlLSUUIYOEYUloDWgrXFSvf7RYjcL9UtYufr9EMeEXM@z>

3c6687c88905 (git: streamline gettext usage via withGettext, 2026-10-05)
/ #569476 added a `withGettext` argument to the `git` package
definition.  We want to keep the closure size for `gitMinimal` down, and
given it primarily exists for use in unattended settings like
`fetchgit`, it doesn't need to have translations of the various
user-visible texts.  Save a bit of extra build time and space by
disabling gettext for `gitMinimal`.
---
 pkgs/by-name/gi/gitMinimal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
index 50ee182426e0..78038cbdb3c7 100644
--- a/pkgs/by-name/gi/gitMinimal/package.nix
+++ b/pkgs/by-name/gi/gitMinimal/package.nix
@@ -13,6 +13,7 @@ git.override (
     pythonSupport = false;
     perlSupport = false;
     withpcre2 = false;
+    withGettext = false;
     cargo = buildPackages.cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle`
     curl = if stdenv.hostPlatform.isFreeBSD then curlMinimal else curl; # Needed for FreeBSD bootstrap
   }
