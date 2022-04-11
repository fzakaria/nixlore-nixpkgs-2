From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Mon, 11 Apr 2022 14:27:18 +0000
Message-ID: <167867.rc847390235@nixpkgs.nixlore.dev>
In-Reply-To: <167867.r938096114@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev> <167867.r938096114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#discussion_r847390235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpiod/default.nix b/pkgs/development/python-modules/gpiod/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  configureFlags = orig.configureFlags or [] ++ [
> +    "--enable-bindings-python"
> +  ];
> +
> +  postInstall = ''
> +    ${orig.postInstall or ""}

```suggestion
  postInstall = orig.postInstall or "" + ''
```
