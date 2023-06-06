From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: unpin boost172
Date: Tue, 06 Jun 2023 20:08:38 +0000
Message-ID: <236317.rc1220262162@nixpkgs.nixlore.dev>
In-Reply-To: <236317.rc1220146631@nixpkgs.nixlore.dev>
References: <236317@nixpkgs.nixlore.dev> <236317.rc1220146631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236317#discussion_r1220262162
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/default.nix b/pkgs/applications/misc/slic3r/default.nix
> @@ -42,10 +42,20 @@ stdenv.mkDerivation rec {
> [...]
> 
> -  # note the boost-compile-error is fixed in
> -  # https://github.com/slic3r/Slic3r/commit/90f108ae8e7a4315f82e317f2141733418d86a68
> -  # this patch can be probably be removed in the next version after 1.3.0
> -  patches = lib.optional (lib.versionAtLeast boost.version "1.56.0") ./boost-compile-error.patch;
> +  patches = [
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/s/slic3r/1.3.0%2Bdfsg1-5/debian/patches/Drop-error-admesh-works-correctly-on-little-endian-machin.patch";

I do like the idea of old expressions working in the future (for bisecting, archeology or whatnot). What do you think?
