From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwarden: 2023.3.2 -> 2023.4.0; backport update to build against Node 18
Date: Sat, 20 May 2023 23:34:02 +0000
Message-ID: <230971.rc1199672563@nixpkgs.nixlore.dev>
In-Reply-To: <230971.rc1190881454@nixpkgs.nixlore.dev>
References: <230971@nixpkgs.nixlore.dev> <230971.rc1190881454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230971#discussion_r1199672563
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/default.nix b/pkgs/tools/security/bitwarden/default.nix
> @@ -102,6 +112,13 @@ buildNpmPackage' {
> [...]
> +  postPatch = ''
> +    if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
> +      echo 'ERROR: electron version mismatch'
> +      exit 1
> +    fi
> +  '';
> +
>    preBuild = ''

The vendoring breaking is actually a different problem, related to the `sourceRoot` (or lack thereof). Unfortunately before it was hidden for me by previous builds of the Cargo vendor (fixed output). Anyway, I reworked it to extract a common `src` using `applyPatches` so that patches can be applied uniformly while still using `sourceRoot`, thus avoiding this problem.

I did move the Electron version check into `preBuild` to avoid the missing `jq` problem (dunno why I didn’t see that fail previously…).
