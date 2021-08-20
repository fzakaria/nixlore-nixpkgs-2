From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firestarter: 1.7.4 -> 2.0
Date: Fri, 20 Aug 2021 19:48:54 +0000
Message-ID: <134992.rc693183273@nixpkgs.nixlore.dev>
In-Reply-To: <134992.patch.4958c8e98b71@nixpkgs.nixlore.dev>
References: <134992@nixpkgs.nixlore.dev> <134992.patch.4958c8e98b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134992#discussion_r693183273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
> @@ -1,32 +1,85 @@
> [...]
> +  ];
> +
> +  enableParalellBuilding = true;
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp FIRESTARTER $out/bin/firestarter
> +    cp src/FIRESTARTER${lib.optionalString withCuda ''_CUDA''} $out/bin/

```suggestion
    cp src/FIRESTARTER${lib.optionalString withCuda "_CUDA"} $out/bin/
```
