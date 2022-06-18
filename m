From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:34:28 +0000
Message-ID: <158486.rc901013391@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901013391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +    patchShebangs .
> +
> +    # Patching the hard-coded [Dd]efaultPath
> +    for subPath in cmd/internal/cli/actions.go internal/pkg/util/env/env.go e2e/env/env.go; do
> +      if [ -f "$subPath" ]; then
> +        echo "Patching [Dd]efaultPath in \"$subPath\""
> +        sed -i 's|^\([ \t]*[Dd]efaultPath[ \t]*[:]\?=[ \t]*\)"[^"]*"|\1"${lib.makeBinPath [ coreutils squashfsTools bash ]}"|' "$subPath"
> +      fi

Silently ignoring files which are not present could get quite hard to debug if things change in the future.
