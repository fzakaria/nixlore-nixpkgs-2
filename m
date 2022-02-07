From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Mon, 07 Feb 2022 00:19:21 +0000
Message-ID: <155108.rc800254714@nixpkgs.nixlore.dev>
In-Reply-To: <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev> <155108.patch.10b7f30936e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#discussion_r800254714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  postPatch = ''
> +    pushd ../Xyce_Regression-Release-${version}
> +    find Netlists -type f -regex ".*\.sh\|.*\.pl" -exec chmod ugo+x {} \;
> +    patchShebangs Netlists/
> +    patchShebangs TestScripts/
> +    # patch script generating functions
> +    sed -i -E 's/\/usr\/bin\/env perl/${builtins.replaceStrings [ "." "/" "-" "!" ] [ "\\." "\\/" "\\-" "\\!" ] perl.outPath}\/bin\/perl/' TestScripts/XyceRegression/Testing/Netlists/RunOptions/runOptions.cir.sh
> +    sed -i -E 's/\/bin\/sh/${builtins.replaceStrings [ "." "/" "-" "!" ] [ "\\." "\\/" "\\-" "\\!" ] bash.outPath}\/bin\/sh/' TestScripts/XyceRegression/Testing/Netlists/RunOptions/runOptions.cir.sh

```suggestion
    sed -i -E 's/\/usr\/bin\/env perl/${builtins.replaceStrings [ "." "/" "-" "!" ] [ "\\." "\\/" "\\-" "\\!" ] perl.outPath}\/bin\/perl/'  \
      TestScripts/XyceRegression/Testing/Netlists/RunOptions/runOptions.cir.sh
    sed -i -E 's/\/bin\/sh/${builtins.replaceStrings [ "." "/" "-" "!" ] [ "\\." "\\/" "\\-" "\\!" ] bash.outPath}\/bin\/sh/' \
      TestScripts/XyceRegression/Testing/Netlists/RunOptions/runOptions.cir.sh
```
