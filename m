From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] box64: Post-0.2.4 refactoring
Date: Tue, 05 Sep 2023 02:05:25 +0000
Message-ID: <251662.rc1315290232@nixpkgs.nixlore.dev>
In-Reply-To: <251662.patch.d8fea65d0202@nixpkgs.nixlore.dev>
References: <251662@nixpkgs.nixlore.dev> <251662.patch.d8fea65d0202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251662#discussion_r1315290232
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -1,42 +1,60 @@
> [...]
> +    repo = "box64";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-iCZv/WvqZkH6i23fSLA/p0nG5/CgzjyU5glVgje4c3w=";
>    };
>  
> +  patches = [
> +    # Fix crash due to regression in SDL1 AudioCallback signature in 0.2.4
> +    # Remove when version > 0.2.4

```suggestion
    # Remove at 0.2.4 release
```
