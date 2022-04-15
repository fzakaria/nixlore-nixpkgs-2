From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Fri, 15 Apr 2022 01:47:23 +0000
Message-ID: <134523.rc850983401@nixpkgs.nixlore.dev>
In-Reply-To: <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev> <134523.patch.cc222b4fea66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#discussion_r850983401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -11,26 +12,52 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p "$out"
> +
> +    if shopt -q dotglob; then dotglobOpt=$?; else dotglobOpt=$?; fi
> +    shopt -s dotglob
> +    for file in usr/*; do
> +      cp -R "$file" "$out"
> +    done
> +    if (( !dotglobOpt )); then shopt -u dotglob; fi

```suggestion
    shopt -s dotglob
    for file in usr/*; do
      cp -R "$file" "$out"
    done
```
