From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Tue, 09 Nov 2021 10:31:30 +0000
Message-ID: <136921.rc745484536@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r745484536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,178 @@
> [...]
> +    # to be a generic solution here.
> +    find $(echo ${lib.makeLibraryPath runtimeLibs} | sed -e 's#:# #g') -name \*.so.\* > $TMPDIR/so.lst
> +    (echo $(cat $TMPDIR/so.lst | wc -l) "libs found in cache \`/etc/ld.so.cache'";
> +      for l in $(<$TMPDIR/so.lst); do
> +        echo "	$(basename $l) (libc6,x86-64) => $l";
> +      done)> $out/lib/factor/ld.so.cache
> +
> +    make linux-x86-64

Missing -j$NIX_BUILD_CORES.
