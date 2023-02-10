From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Fri, 10 Feb 2023 00:51:25 +0000
Message-ID: <214943.rc1102169349@nixpkgs.nixlore.dev>
In-Reply-To: <214943.patch.e786716a2e25@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.patch.e786716a2e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1102169349
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix b/pkgs/development/libraries/qt-6/examples/qtbase/i18n.nix
> @@ -0,0 +1,28 @@
> [...]
> +  prePatch = ''
> +    cd examples/widgets/tools/i18n
> +  '';
> +  # tries install to ${qtbase.out}/examples/
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp i18n $out/bin
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm 555 i18n "$out/bin/i18n"
    runHook postInstall
  '';
```
