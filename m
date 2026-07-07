From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 07 Jul 2026 17:37:33 +0000
Message-ID: <205690.c4906733179@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4906733179
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters Here some steps:


1. Apply this magic patch to expose verbatim attrs in meta:
	
	*note: This is just a simple way to get `env` exposed from derivations.*

	```patch
	diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
	index cc51c3e3528e..b04b6bebd220 100644
	--- a/pkgs/stdenv/generic/check-meta.nix
	+++ b/pkgs/stdenv/generic/check-meta.nix
	@@ -577,6 +577,8 @@ let
	     }
	     // attrs.meta or { }
	     // {
	+      inherit attrs;
	+
	       # Fill `meta.position` to identify the source location of the package.
	       ${if pos == null then null else "position"} = pos.file + ":" + toString pos.line;
	```
	
2. Get the script from the gist and save it to something like `env.nix`
3. Run it - `nix eval -f ./env.nix --impure --json | tee out.json`
4. grab a cup of coffee and wait
