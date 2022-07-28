From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc-cli: init at v1.0
Date: Thu, 28 Jul 2022 09:35:38 +0000
Message-ID: <182571.rc932000138@nixpkgs.nixlore.dev>
In-Reply-To: <182571.patch.778a5c2499b4@nixpkgs.nixlore.dev>
References: <182571@nixpkgs.nixlore.dev> <182571.patch.778a5c2499b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182571#discussion_r932000138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/hedgedoc-cli/default.nix b/pkgs/tools/admin/hedgedoc-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v1.0";
> +    sha256 = "uz+lkRRUTRr8WR295esNEbgjlZ/Em7mBk6Nx0BWLfg4=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D --mode=0755 --target-directory=$out/bin $src/bin/codimd
> +    ln -s $out/bin/codimd $out/bin/hedgedoc-cli

```suggestion
    install -Dm0755 -t $out/bin $src/bin/hedgedoc-cli
```
