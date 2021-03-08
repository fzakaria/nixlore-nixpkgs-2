From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Mon, 08 Mar 2021 11:46:37 +0000
Message-ID: <114449.rc589363338@nixpkgs.nixlore.dev>
In-Reply-To: <114449.patch.2ebd5906b851@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.patch.2ebd5906b851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589363338
X-GitHub-Login: SuperSandro2000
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

```suggestion
    cat > $out/bin/run-ethereum-test-net <<EOF
    #!/bin/sh
    ORIG_GERBIL_LOADPATH="\$GERBIL_LOADPATH"
    ORIG_GERBIL_PATH="\$GERBIL_PATH"
    ORIG_GERBIL_HOME="\$GERBIL_HOME"
    unset GERBIL_HOME
    GERBIL_LOADPATH="${gerbil-support.gerbilLoadPath (["$out"] ++ gerbilInputs)}"
    GERBIL_PATH="\$HOME/.cache/gerbil-ethereum/gerbil"
    export GERBIL_PATH GERBIL_LOADPATH GLOW_SOURCE ORIG_GERBIL_PATH ORIG_GERBIL_LOADPATH
    exec ${gerbil}/bin/gxi $out/gerbil/lib/mukn/ethereum/scripts/run-ethereum-test-net.ss "\$@"
    EOF
```
EOF heredoc is more widely used.
