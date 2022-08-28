From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix glibc locales on cross endian
Date: Sun, 28 Aug 2022 19:50:56 +0000
Message-ID: <188381.rc956773913@nixpkgs.nixlore.dev>
In-Reply-To: <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
References: <188381@nixpkgs.nixlore.dev> <188381.patch.81c37edce4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188381#discussion_r956773913
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -25,13 +25,18 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
>      ''
>        mkdir -p $TMPDIR/"${buildPackages.glibc.out}/lib/locale"
>  
>        echo 'C.UTF-8/UTF-8 \' >> ../glibc-2*/localedata/SUPPORTED
>  
>        # Hack to allow building of the locales (needed since glibc-2.12)
> -      sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef --prefix='$TMPDIR',' ../glibc-2*/localedata/Makefile
> +      sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef --prefix='$TMPDIR' ${endianFlag},' ../glibc-2*/localedata/Makefile

Hmm, it doesn't feel right to add this too to this line. Could it maybe be separated out to prevent putting all kind of logic into this line?
