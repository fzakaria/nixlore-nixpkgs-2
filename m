From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 03:07:34 +0000
Message-ID: <225054.rc1160403765@nixpkgs.nixlore.dev>
In-Reply-To: <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.patch.3fdb0346d778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160403765
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    composer install --no-interaction --optimize-autoloader --no-dev
> +
> +    mkdir -p $out/share/php/phpactor $out/bin
> +    cp -r . $out/share/php/phpactor
> +    ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
> +  '';
> +
> +  dontInstall = true;

```suggestion
  installPhase = ''
    mkdir -p $out/share/php/phpactor $out/bin
    cp -r . $out/share/php/phpactor
    ln -s $out/share/php/phpactor/bin/phpactor $out/bin/phpactor
  '';
```
