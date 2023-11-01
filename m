From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Wed, 01 Nov 2023 13:01:19 +0000
Message-ID: <247713.rc1378772037@nixpkgs.nixlore.dev>
In-Reply-To: <247713.r1708169197@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.r1708169197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1378772037
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tidgi/default.nix b/pkgs/applications/misc/tidgi/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ unzip ];
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/Applications
    cp -r *.app $out/Applications

    runHook postInstall
  '';
```
