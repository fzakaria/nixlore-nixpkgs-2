From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromedriver: add dbus to libraries, correct LD_LIBRARY_PATH wrapping
Date: Tue, 28 Sep 2021 20:58:50 +0000
Message-ID: <139723.rc717959156@nixpkgs.nixlore.dev>
In-Reply-To: <139723.patch.852612eac99d@nixpkgs.nixlore.dev>
References: <139723@nixpkgs.nixlore.dev> <139723.patch.852612eac99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139723#discussion_r717959156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
> @@ -46,9 +48,12 @@ in stdenv.mkDerivation rec {
> [...]
>    '' + lib.optionalString (!stdenv.isDarwin) ''
>      patchelf --set-interpreter ${glibc.out}/lib/ld-linux-x86-64.so.2 $out/bin/chromedriver
> -    wrapProgram "$out/bin/chromedriver" --prefix LD_LIBRARY_PATH : "${libs}:\$LD_LIBRARY_PATH"
> +    wrapProgram "$out/bin/chromedriver" --prefix LD_LIBRARY_PATH : "${libs}"
>    '';
>  
> +  passthru.tests.version =
> +    testVersion { package = chromedriver; };

```suggestion
  passthru.tests.version = testVersion { package = chromedriver; };
```
