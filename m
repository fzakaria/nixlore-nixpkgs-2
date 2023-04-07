From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: init at 2023.01.21
Date: Fri, 07 Apr 2023 09:34:16 +0000
Message-ID: <225054.rc1160581700@nixpkgs.nixlore.dev>
In-Reply-To: <225054.rc1160389238@nixpkgs.nixlore.dev>
References: <225054@nixpkgs.nixlore.dev> <225054.rc1160389238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225054#discussion_r1160581700
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildPhase = ''
> +    patchShebangs .
> +    substituteInPlace composer.json \
> +      --replace '"config": {' '"config": { "autoloader-suffix": "Phpactor",' \
> +      --replace '"name": "phpactor/phpactor",' '"name": "phpactor/phpactor", "version": "${version}",'
> +
> +    composer dump-autoload --optimize --no-dev

Oh, right the derivation output includes paths to other derivations in shebangs so FOD cannot really be used for the package. At best, you could create a FOD for the vendor directory.
