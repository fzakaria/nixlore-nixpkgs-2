From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Fri, 04 Aug 2023 10:32:07 +0000
Message-ID: <247082.rc1284260239@nixpkgs.nixlore.dev>
In-Reply-To: <247082.patch.935c3fe4062f@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev> <247082.patch.935c3fe4062f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#discussion_r1284260239
X-GitHub-Login: pbsds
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

Any specific reason this is not inside the darwin optional?
