From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrok: init at 0.3.4
Date: Wed, 05 Apr 2023 23:46:39 +0000
Message-ID: <221863.rc1159143207@nixpkgs.nixlore.dev>
In-Reply-To: <221863@nixpkgs.nixlore.dev>
References: <221863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221863#discussion_r1159143207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zrok-bin/default.nix b/pkgs/tools/networking/zrok-bin/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [ patchelf ];
> +
> +  installPhase = let
> +    interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
> +    in ''
> +    mkdir -p $out/bin
> +    cp zrok $out/bin/
> +    chmod ugo+x $out/bin/zrok

```suggestion
    chmod +x $out/bin/zrok
```
