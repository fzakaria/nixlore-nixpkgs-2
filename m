From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: 1.4 -> 2.0
Date: Fri, 28 Jan 2022 10:52:31 +0000
Message-ID: <157108.rc794398251@nixpkgs.nixlore.dev>
In-Reply-To: <157108.patch.4faffdd2779d@nixpkgs.nixlore.dev>
References: <157108@nixpkgs.nixlore.dev> <157108.patch.4faffdd2779d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157108#discussion_r794398251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -65,6 +68,20 @@ in stdenv.mkDerivation rec {
> [...]
> +    updateScript = writeScript "update-poke" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl pcre common-updater-scripts
> +
> +      set -eu -o pipefail
> +
> +      # Expect the text in format of 'poke 2.0 <...>'
> +      new_version="$(curl -s http://www.jemarch.net/poke |

```suggestion
      new_version="$(curl -s https://www.jemarch.net/poke |
```
