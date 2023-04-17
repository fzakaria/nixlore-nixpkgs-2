From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:53:02 +0000
Message-ID: <225401.rc1168571966@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.0229594a53d0@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.0229594a53d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168571966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
> @@ -1,33 +1,23 @@
> [...]
> -  dontUnpack = true;
> -
> -  nativeBuildInputs = [ makeWrapper ];
> +  php = (inputs.php.buildEnv {
> +    extensions = ({ enabled, all }: enabled ++ (with all; [
> +      ast
> +    ]));
> +  });

```suggestion
  php = php.buildEnv {
    extensions = ({ enabled, all }: enabled ++ (with all; [
      ast
    ]));
  };
```
this should work as we are not using rec here, otherwise I would move it into a let in again or rename php to phpPackage or similar.
