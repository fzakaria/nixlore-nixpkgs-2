From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Tue, 09 Mar 2021 02:27:02 +0000
Message-ID: <114449.rc589893021@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc589363338@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc589363338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589893021
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-ethereum.nix b/pkgs/development/compilers/gerbil/gerbil-ethereum.nix
> @@ -1,28 +1,45 @@
> [...]
> +    ORIG_GERBIL_PATH="\$GERBIL_PATH"
> +    ORIG_GERBIL_HOME="\$GERBIL_HOME"
> +    unset GERBIL_HOME
> +    GERBIL_LOADPATH="${gerbil-support.gerbilLoadPath (["$out"] ++ gerbilInputs)}"
> +    GERBIL_PATH="\$HOME/.cache/gerbil-ethereum/gerbil"
> +    export GERBIL_PATH GERBIL_LOADPATH GLOW_SOURCE ORIG_GERBIL_PATH ORIG_GERBIL_LOADPATH
> +    exec ${gerbil}/bin/gxi $out/gerbil/lib/mukn/ethereum/scripts/run-ethereum-test-net.ss "\$@"
> +    END

Done
