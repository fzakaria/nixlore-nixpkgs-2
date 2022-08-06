From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinx-issues: init at 3.0.1
Date: Sat, 06 Aug 2022 23:01:09 +0000
Message-ID: <172727.rc939583835@nixpkgs.nixlore.dev>
In-Reply-To: <172727.patch.ecc71e2ffa4e@nixpkgs.nixlore.dev>
References: <172727@nixpkgs.nixlore.dev> <172727.patch.ecc71e2ffa4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172727#discussion_r939583835
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-issues/default.nix b/pkgs/development/python-modules/sphinx-issues/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postBuild = ''
> +    pandoc -f rst -t html --standalone < README.rst > README.html
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $doc/share/doc/$name
> +    cp README.html $doc/share/doc/$name

```suggestion
    mkdir -p $doc/share/doc/$name/html
    cp README.html $doc/share/doc/$name/html/
```
