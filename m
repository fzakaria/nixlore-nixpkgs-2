From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Tue, 04 Oct 2022 10:08:21 +0000
Message-ID: <187032.rc986681918@nixpkgs.nixlore.dev>
In-Reply-To: <187032.patch.d51a388543d5@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.patch.d51a388543d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r986681918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -27,19 +27,31 @@ buildPythonPackage rec {
> [...]
> +  # Allow linkify-it-py v2.
> +  # This only affects projects that depend on 'markdown-it-py[linkify]'
> +  # https://github.com/executablebooks/markdown-it-py/pull/218
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace \
> +        'linkify = ["linkify-it-py~=1.0"]' \
> +        'linkify = ["linkify-it-py>=1,<3"]'

```suggestion
  postPatch = ''
    # Allow linkify-it-py v2.
    # This only affects projects that depend on 'markdown-it-py[linkify]'
    # https://github.com/executablebooks/markdown-it-py/pull/218
    substituteInPlace pyproject.toml \
      --replace "linkify-it-py~=1.0" "linkify-it-py>=1,<3"
```
