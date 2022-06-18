From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:35:46 +0000
Message-ID: <158486.rc901013477@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901013477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +    # shellcheck disable=SC2086
> +    flagsArray=( $configureFlags "''${configureFlagsArray[@]}" )
> +    echoCmd 'configure flags' "''${flagsArray[@]}"
> +    # shellcheck disable=SC2086
> +    $configureScript -V ${version} "''${flagsArray[@]}"
> +    unset flagsArray
> +
> +    # End of the code from pkgs/stdenv/generic/setup.sh configurPhase

I don't think this is a good idea for long term maintenance. It would be way easier to just run compile and concat the flags from above together.
