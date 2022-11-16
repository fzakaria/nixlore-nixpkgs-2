From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.6 -> 5.7.8
Date: Wed, 16 Nov 2022 02:02:43 +0000
Message-ID: <201087.rc1023430172@nixpkgs.nixlore.dev>
In-Reply-To: <201087.patch.1a047a95484a@nixpkgs.nixlore.dev>
References: <201087@nixpkgs.nixlore.dev> <201087.patch.1a047a95484a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201087#discussion_r1023430172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -9,60 +9,77 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    radare2
> +  ];
> +
> +  postBuild = ''
> +    pushd ../../../iaito-translations
> +    make build PREFIX=$out

```suggestion
    make build PREFIX=$out -j$NIX_BUILD_CORES
```
