From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cargo/hooks: allow hooks to be disabled
Date: Mon, 01 Mar 2021 23:21:15 +0000
Message-ID: <114716.rc585123400@nixpkgs.nixlore.dev>
In-Reply-To: <114716.rc584435865@nixpkgs.nixlore.dev>
References: <114716@nixpkgs.nixlore.dev> <114716.rc584435865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114716#discussion_r585123400
X-GitHub-Login: worldofpeace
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

I think the meson hook also does a `dontUseMesonConfigure`. Not very pleasant, but I guess it's used in more than one place and isn't too bad.
