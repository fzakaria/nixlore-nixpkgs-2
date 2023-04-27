From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Thu, 27 Apr 2023 06:15:49 +0000
Message-ID: <227286.rc1178670872@nixpkgs.nixlore.dev>
In-Reply-To: <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev> <227286.patch.b7b2b2ad28d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#discussion_r1178670872
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dart-sass-embedded/default.nix b/pkgs/misc/dart-sass-embedded/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    }."${system}";
> +    hash = {
> +      "x86_64-linux" = "sha256-szSKhLnUan1dNjwkDbcZHVyML81MtGTQ2d9KA41eQo4=";
> +      "aarch64-linux" = "sha256-W8kmTvZhLEQes0LCA/udzsYpbGIAe68qqNDtTdovIRA=";
> +      "x86_64-darwin" = "sha256-LS2kd8mkEtdFMkeT3qEDpd08Ie2Dy+7uaY/0/wuHGLU=";
> +      "aarch64-darwin" = "sha256-LEd7QZDPFkqBzBUxXEpBFyCpHYtoHIvHsKwmK1XbHro=";
> +    }."${system}";
> +  };

The following doesn't repeat itself as much.
And uses `stdenvNoCC.hostPlatform.system` instead of `system` (and a `throw`).

Might also fix `ofborg eval`, not entirely sure how that's run, though.

~~Also, could this be built from source instead? :)~~ dart projects can't be built from source in nixpkgs yet. 

```suggestion
  src = let base = "https://github.com/sass/dart-sass-embedded/releases/download/${version}/sass_embedded-${version}"; in
    fetchurl {
      "x86_64-linux" = {
        url = "${base}-linux-x64.tar.gz";
        hash = "sha256-szSKhLnUan1dNjwkDbcZHVyML81MtGTQ2d9KA41eQo4=";
      };
      "aarch64-linux" = {
        url = "${base}-linux-arm64.tar.gz";
        hash = "sha256-W8kmTvZhLEQes0LCA/udzsYpbGIAe68qqNDtTdovIRA=";
      };
      "x86_64-darwin" = {
        url = "${base}-macos-x64.tar.gz";
        hash = "sha256-LS2kd8mkEtdFMkeT3qEDpd08Ie2Dy+7uaY/0/wuHGLU=";
      };
      "aarch64-darwin" = {
        url = "${base}-macos-arm64.tar.gz";
        hash = "sha256-LEd7QZDPFkqBzBUxXEpBFyCpHYtoHIvHsKwmK1XbHro=";
      };
    }."${stdenvNoCC.hostPlatform.system}" or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
```
