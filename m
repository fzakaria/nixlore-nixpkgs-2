From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 6.9.11-29 -> 6.9.11-57
Date: Sat, 23 Jan 2021 20:10:18 +0000
Message-ID: <109244.rc563193877@nixpkgs.nixlore.dev>
In-Reply-To: <109244.patch.d66f0457d8cd@nixpkgs.nixlore.dev>
References: <109244@nixpkgs.nixlore.dev> <109244.patch.d66f0457d8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109244#discussion_r563193877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
> @@ -12,39 +12,19 @@ let
> [...]
> -    patches = [];
> -  }
> -    # Freeze version on mingw so we don't need to port the patch too often.
> -    # FIXME: This version has multiple security vulnerabilities
> -    // lib.optionalAttrs (stdenv.hostPlatform.isMinGW) {
> -        version = "6.9.2-0";
> -        sha256 = "17ir8bw1j7g7srqmsz3rx780sgnc21zfn0kwyj78iazrywldx8h7";
> -        patches = [(fetchpatch {

Please remove fetchpatch from inputs.
