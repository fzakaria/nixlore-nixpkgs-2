From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.20 -> 2.2.21
Date: Wed, 29 Jul 2020 19:08:49 +0000
Message-ID: <93976.rc462524820@nixpkgs.nixlore.dev>
In-Reply-To: <93976.rc460993862@nixpkgs.nixlore.dev>
References: <93976@nixpkgs.nixlore.dev> <93976.rc460993862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93976#discussion_r462524820
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -38,8 +38,10 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>    postPatch = ''
> -    sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' \
> -        configure doc/dirmngr.texi doc/gnupg.info-1
> +    sed -i 's,hkps://hkps.pool.sks-keyservers.net,hkps://keys.openpgp.org,g' configure doc/dirmngr.texi doc/gnupg.info-1
> +    # Fix broken SOURCE_DATE_EPOCH usage
> +    sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.am
> +    sed -i 's/$SOURCE_DATE_EPOCH/''${SOURCE_DATE_EPOCH}/' doc/Makefile.in

Another thought: If we use `replace-literal -T` instead of `sed` to fix the URLs we can simply ignore the broken SOURCE_DATE_EPOCH, since that path in the Makefiles should never be triggered. :)

edit: support for SOURCE_DATE_EPOCH was integrated on my suggestion so the missing `$` might be partially my fault (see https://dev.gnupg.org/T4947).

Short version: we introduce impurity via file modification timestamps in the postPatch hook. Debian solves this by ignoring the impurity and thus blocking it from leaking into the build result.
With SOURCE_DATE_EPOCH we are changing the build result (specifically the timestamps inside the documentation) in an implicit, but deterministic way.
With all the back and forth we had here and in the PR linked above, I'd vote for preventing the impurity in the first place. As long as `substituteInPlace -T` does not exists, `replace-literal -T` is the way to go.
