From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foma: init at 0.9.18alpha
Date: Thu, 07 Jan 2021 03:04:09 +0000
Message-ID: <108633.rc553083484@nixpkgs.nixlore.dev>
In-Reply-To: <108633.patch.926854440ffd@nixpkgs.nixlore.dev>
References: <108633@nixpkgs.nixlore.dev> <108633.patch.926854440ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108633#discussion_r553083484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/foma/default.nix b/pkgs/tools/misc/foma/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  sourceRoot = "source/foma";
> +
> +  nativeBuildInputs = [ flex bison ];
> +  buildInputs = [ zlib readline ];
> +
> +  patchPhase = ''
> +    substituteInPlace Makefile --replace '-ltermcap' ' ' \
> +                               --replace '/usr/local' '$(out)'

```suggestion
    substituteInPlace Makefile --replace '-ltermcap' ' ' \
      --replace '/usr/local' '$(out)'
```
