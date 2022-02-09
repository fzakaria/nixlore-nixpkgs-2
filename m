From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Wed, 09 Feb 2022 11:06:17 +0000
Message-ID: <155108.rc802544817@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r802544817
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,173 @@
> [...]
> +    pushd ../source
> +    find Netlists -type f -regex ".*\.sh\|.*\.pl" -exec chmod ugo+x {} \;
> +    # some tests generate new files, some overwrite netlists
> +    find . -type d -exec chmod u+w {} \;
> +    find . -type f -name "*.cir" -exec chmod u+w {} \;
> +    patchShebangs Netlists/ TestScripts/
> +    # patch script generating functions
> +    sed -i -E 's/\/usr\/bin\/env perl/${builtins.replaceStrings [ "." "/" "-" "!" ] [ "\\." "\\/" "\\-" "\\!" ] perl.outPath}\/bin\/perl/'  \

```suggestion
    sed -i -E 's|/usr/bin/env perl|${lib.escapeRegex perl.outPath}/bin/perl|'  \
```
