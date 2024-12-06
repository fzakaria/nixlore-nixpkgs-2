From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanservjs: init at 2.27.1; nixos/scanservjs: init
Date: Fri, 06 Dec 2024 08:11:38 +0000
Message-ID: <249806.rc1872785055@nixpkgs.nixlore.dev>
In-Reply-To: <249806.patch.630883277514@nixpkgs.nixlore.dev>
References: <249806@nixpkgs.nixlore.dev> <249806.patch.630883277514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249806#discussion_r1872785055
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      }
> +    }
> +    substituteInPlace src/api.js --replace 'NIX_OUT_PLACEHOLDER' "$out"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    makeWrapper ${nodejs}/bin/node $out/bin/scanservjs \

```suggestion
    makeWrapper ${lib.getExe nodejs} $out/bin/scanservjs \
```
