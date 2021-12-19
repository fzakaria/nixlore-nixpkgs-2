From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimize mentions of nix-env -i without -A in nixpkgs manual
Date: Sun, 19 Dec 2021 17:15:36 +0000
Message-ID: <145103.rc771977307@nixpkgs.nixlore.dev>
In-Reply-To: <145103.rc771880041@nixpkgs.nixlore.dev>
References: <145103@nixpkgs.nixlore.dev> <145103.rc771880041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145103#discussion_r771977307
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
> @@ -43,13 +43,13 @@
> [...]
>        - Make sure it’s in `pkgs/top-level/all-packages.nix`
> -      - `nix-env -i pkg-name -f <path to your local nixpkgs folder>`
> +      - `nix-env -iA pkg-attribute-name -f <path to your local nixpkgs folder>`
>      - _If you don’t want to install pkg in you profile_.
> -      - `nix-build -A pkg-attribute-name <path to your local nixpkgs folder>/default.nix` and check results in the folder `result`. It will appear in the same directory where you did `nix-build`.
> -    - If you did `nix-env -i pkg-name` you can do `nix-env -e pkg-name` to uninstall it from your system.
> +      - `nix-build -A pkg-attribute-name <path to your local nixpkgs folder>` and check results in the folder `result`. It will appear in the same directory where you did `nix-build`.
> +    - If you installed your package with `nix-env`, you can run `nix-env -e pkg-name` where `pkg-name` is as reported by `nix-env -q` to uninstall it from your system.

for me `nix-env -qP` and `nix-env -q` reports the same thing, except for an index number.
```
$  nix-env -qP    
1  home-manager-path
0  matrix-dl-unstable-2019-09-22
                                                                                                                                                                                              
$  nix-env -q 
home-manager-path
matrix-dl-unstable-2019-09-22
```
