From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 14:24:07 +0000
Message-ID: <243027.rc1262640965@nixpkgs.nixlore.dev>
In-Reply-To: <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev> <243027.patch.0c38ea414063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#discussion_r1262640965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nodehun/default.nix b/pkgs/development/tools/nodehun/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rm node_modules/node-addon-api/tools/conversion.js
> +  '';
> +
> +  doInstallCheck = true;
> +  postInstallCheck = ''
> +    # Smoke check: require() works
> +    export NODE_PATH=$out/lib/node_modules
> +    echo 'require("nodehun")' | ${nodejs}/bin/node -

```suggestion
    echo 'require("nodehun")' | node -
```
this should go into nativeCheckInputs
