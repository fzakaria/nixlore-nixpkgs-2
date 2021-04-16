From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 22:20:05 +0000
Message-ID: <119604.rc615148630@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r615148630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,64 @@
> [...]
> +    substituteInPlace CMakeLists.txt \
> +      --replace lib/libstracciatella_c_api.a ${libstracciatella}/lib/libstracciatella_c_api.a \
> +      --replace include/stracciatella ${libstracciatella}/include/stracciatella \
> +      --replace bin/ja2-resource-pack ${libstracciatella}/bin/ja2-resource-pack
> +
> +    # Patch dependencies that are usually loaded by url
> +    substituteInPlace dependencies/lib-string_theory/builder/CMakeLists.txt.in \
> +      --replace ${stringTheoryUrl} file://${stringTheory}

```suggestion
      --replace ${stringTheory.url} file://${stringTheory}
```
This should be the same.
