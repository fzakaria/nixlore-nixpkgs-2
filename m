From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: use buildDotnetModule, add update script
Date: Sun, 18 Sep 2022 15:11:46 +0000
Message-ID: <191541.rc973735553@nixpkgs.nixlore.dev>
In-Reply-To: <191541.patch.23b5641bba7d@nixpkgs.nixlore.dev>
References: <191541@nixpkgs.nixlore.dev> <191541.patch.23b5641bba7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191541#discussion_r973735553
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -294,49 +257,15 @@ stdenv.mkDerivation rec {
> [...]
> -      cd "$rundir"
> -      deps_file=''${1-"/tmp/${pname}-deps.nix"}
> -      printf "\n* Make %s file\n" "$(basename "$deps_file")"
> -      nuget-to-nix "$workdir/nuget_pkgs" > "$deps_file"
> -      printf "\n* Dependency file writen to %s" "$deps_file"
> -    '';
> -  };
> +  passthru.updateScript = ./update.sh;

Does the new update script take care of all of the dependencies for the supported platforms?
