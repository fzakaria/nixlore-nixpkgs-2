From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandoc: init at 2.4
Date: Wed, 16 Oct 2024 18:28:40 +0000
Message-ID: <222053.rc1803607641@nixpkgs.nixlore.dev>
In-Reply-To: <222053.patch.efaace431d3d@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev> <222053.patch.efaace431d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053#discussion_r1803607641
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Library Pandoc's data model for markdown documents";
> +    homepage = "https://boisgera.github.io/pandoc/";
> +    changelog = "https://github.com/boisgera/pandoc/blob/v${version}/mkdocs/changelog.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jupblb ];
> +  };

`meta = with lib;` is an antipattern.

```suggestion
  meta = {
    description = "Library Pandoc's data model for markdown documents";
    homepage = "https://boisgera.github.io/pandoc/";
    changelog = "https://github.com/boisgera/pandoc/blob/v${version}/mkdocs/changelog.md";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ jupblb ];
  };
```
