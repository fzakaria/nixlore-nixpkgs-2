From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fx_cast: 0.1.2 -> 0.2.0
Date: Wed, 08 Jun 2022 11:59:21 +0000
Message-ID: <176821.rc892269806@nixpkgs.nixlore.dev>
In-Reply-To: <176821.patch.6850695d67d7@nixpkgs.nixlore.dev>
References: <176821@nixpkgs.nixlore.dev> <176821.patch.6850695d67d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176821#discussion_r892269806
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fx_cast/default.nix b/pkgs/tools/misc/fx_cast/default.nix
> @@ -3,14 +3,15 @@
> [...]
>  # ```
> +# git clone https://github.com/hensm/fx_cast.git
>  # cd fx_cast/app
>  # # Add `"name": "fx_cast_bridge", "version": "...",` to package.json and package-lock.json
> -# nix run nixpkgs.nodePackages.node2nix -c node2nix -l package-lock.json -d
> -# cp -v node-*.nix package*.json ~/p/nixpkgs/pkgs/tools/misc/fx_cast/app
> +# nix run nixpkgs#nodePackages.node2nix -- -c node2nix -l package-lock.json -d
> +# cp -v node-*.nix package*.json ${nixpkgs_path}/pkgs/tools/misc/fx_cast/

```suggestion
# cp -v node-*.nix package*.json ${nixpkgs_path:?}/pkgs/tools/misc/fx_cast/
```

Just makes the error message a bit nicer.
