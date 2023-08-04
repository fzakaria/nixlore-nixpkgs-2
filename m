From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Fri, 04 Aug 2023 10:35:39 +0000
Message-ID: <247082.rc1284263162@nixpkgs.nixlore.dev>
In-Reply-To: <247082.rc1284260239@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev> <247082.rc1284260239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#discussion_r1284263162
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/default.nix b/pkgs/development/libraries/libbsd/default.nix
> @@ -1,28 +1,48 @@
> [...]
> +
>    nativeBuildInputs = [ autoreconfHook ];
>    propagatedBuildInputs = [ libmd ];
>  
> -  patches = [ ./darwin.patch ];
> +  patches = [
> +    # Temporary fix to make `src/progname.c` compile on Darwin
> +    ./darwin-fix-getprogname.patch

It should be correct for all platforms (unlike the macOS-specific hack in the other patch), and on Linux it's a no-op, so I lean towards avoiding source code divergence between platforms where possible (e.g., if I think it would be reasonable for it to be committed upstream theres no reason to make it conditional; the only reason I'm not PRing this is that apparently there is a bunch of macOS porting work in the pipeline for `libbsd` already so it's likely redundant).

Arguably that means `darwin-fix-getprogname.patch` is a misleading name but I couldn't think of a better one (`fix-getprogname-on-platforms-with-__progname-support.patch` is a bit long...).
