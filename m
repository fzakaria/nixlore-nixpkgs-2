From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Mon, 29 May 2023 10:56:32 +0000
Message-ID: <167249.rc1209194757@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1209194757
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sed -i 's/[><=]=[0-9.]*//' requirements.txt
> +
> +    # Remove dev packages
> +    cat <<EOF | sed --in-place --file - requirements.txt
> +/pytest/d
> +/pycodestyle/d
> +EOF
> +  '';

Nice `sed` script. Can you try to use `pythonRelaxDepsHook`? Quoting from `python.section.md`:

```nix
  nativeBuildInputs = [
    pythonRelaxDepsHook
  ];
  pythonRelaxDeps = [
    "pkg1"
    "pkg3"
  ];
  pythonRemoveDeps = [
    "pkg2"
  ];
```
