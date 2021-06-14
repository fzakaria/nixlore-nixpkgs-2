From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.0.2 -> 2.1.1
Date: Mon, 14 Jun 2021 14:43:17 +0000
Message-ID: <126839.rc651012278@nixpkgs.nixlore.dev>
In-Reply-To: <126839.patch.01c3d13a359a@nixpkgs.nixlore.dev>
References: <126839@nixpkgs.nixlore.dev> <126839.patch.01c3d13a359a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126839#discussion_r651012278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -5,15 +5,22 @@
> [...]
>    };
>  
> +  prePatch = ''
> +    echo "prepatching"
> +    substituteInPlace ./setup.py \
> +      --replace '0.12.1' '0.12.2'
> +    echo "finished patching"
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace setup.py \
      --replace 'python-Levenshtein==0.12.1' 'python-Levenshtein>=0.12.1'
  '';
```
