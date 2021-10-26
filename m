From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Tue, 26 Oct 2021 15:20:14 +0000
Message-ID: <142415.rc736658937@nixpkgs.nixlore.dev>
In-Reply-To: <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r736658937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -1,21 +1,46 @@
> [...]
> +
>    postInstall =
>      ''
>        mkdir -p $dev/bin
>        mv $out/bin/libotf-config $dev/bin/
> +      substituteInPlace $dev/bin/libotf-config \
> +        --replace "pkg-config" "${pkg-config}/bin/pkg-config"
>      '';

```suggestion
  postInstall = ''
    mkdir -p $dev/bin
    mv $out/bin/libotf-config $dev/bin/
    substituteInPlace $dev/bin/libotf-config \
      --replace "pkg-config" "${pkg-config}/bin/pkg-config"
  '';
```
