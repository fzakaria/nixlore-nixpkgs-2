From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Sat, 16 Apr 2022 10:43:42 +0000
Message-ID: <141400.rc851614379@nixpkgs.nixlore.dev>
In-Reply-To: <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.patch.174995d14f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r851614379
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +250,60 @@ rec {
> [...]
> +      destination = "/bin/${name}";
> +      text = ''
> +        #!${runtimeShell}
> +        set -o errexit
> +        set -o nounset
> +        set -o pipefail
> +
> +        export PATH="${lib.makeBinPath runtimeInputs}:$PATH"

Why prefix the PATH?
Isn't our goal to have pure scripts and therefore the PATH should be replaced?
Prefixing the PATH incentivizes the script to have undefined runtime deps. It's very likely that authors forget to specify dependencies, because the script will just work on their machine.
