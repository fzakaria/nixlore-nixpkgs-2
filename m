From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: add darwin support
Date: Thu, 15 Sep 2022 12:29:22 +0000
Message-ID: <189206.rc971924294@nixpkgs.nixlore.dev>
In-Reply-To: <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
References: <189206@nixpkgs.nixlore.dev> <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189206#discussion_r971924294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,31 +1,50 @@
> [...]
> +      sha256 = "sha256-tBeqzllMuogrGcJxGqEl2DdNXaiwok3yhzWSdlWY5Fc=";
> +    };
> +    x86_64-linux = fetchurl {
> +      url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-x86_64.tar.gz";
> +      sha256 = "sha256-PuGnz2YdAhriavwnuf5Qyy0cnCeRHlWC6dQzfr7bLHk=";
> +    };
> +  };
> +  src = srcs.${stdenv.hostPlatform.system};

```suggestion
  src = srcs.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
```
otherwise this will generate syntax errors if evaluated on other platforms.
