From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cargo/hooks: allow hooks to be disabled
Date: Mon, 01 Mar 2021 04:11:17 +0000
Message-ID: <114716.rc584435865@nixpkgs.nixlore.dev>
In-Reply-To: <114716.patch.b6b8e2a58301@nixpkgs.nixlore.dev>
References: <114716@nixpkgs.nixlore.dev> <114716.patch.b6b8e2a58301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114716#discussion_r584435865
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
> @@ -32,4 +32,6 @@ cargoBuildHook() {
>      echo "Finished cargoBuildHook"
>  }
>  
> -buildPhase=cargoBuildHook
> +if [ -z "${dontUseCargoBuild-}" ] && [ -z "${buildPhase-}" ]; then

Name bikeshedding: `dontCargoBuild`? To bring it in line with e.g. `dontConfigure`, `dontBuild`, etc.
