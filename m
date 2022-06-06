From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Mon, 06 Jun 2022 08:27:35 +0000
Message-ID: <176253.rc889931847@nixpkgs.nixlore.dev>
In-Reply-To: <176253.rc889893437@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev> <176253.rc889893437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#discussion_r889931847
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/setup-hook.sh b/pkgs/tools/archivers/unzip/setup-hook.sh
> @@ -1,5 +1,11 @@
> [...]
> -    unzip -qq "$curSrc"
> +
> +    # UTF-8 locale is needed for unzip on glibc to handle UTF-8 symbols:
> +    #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
> +    # Otherwise unzip unpacks escaped file names as if '-U' options was in effect.
> +    #
> +    # Pick en_US.UTF-8 as most possible to be present on glibc, musl and darwin.
> +    LANG=en_US.UTF-8 unzip -qq "$curSrc"

AFAIU `C.UTF-8` is not supported on macos. `musl` would probably work (not sure either).
