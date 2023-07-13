From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 15:37:16 +0000
Message-ID: <243062.rc1262739487@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262739487
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,83 @@
> [...]
> +  # After each build, the output is copied to that directory.
> +  # Using rsync here, instead of `cp`, to get as close to an atomic
> +  # directory copy operation as possible. `--delay-updates` should
> +  # also go towards that.
> +  build_and_copy = pkgs.writeShellScriptBin "build_and_copy" ''
> +    set -euxo pipefail
> +
> +    # `--no-out-link`: changes to pwd trigger build (infinite rebuild loop)

you can still use an out link in a temporary place out of the source directory you're building from. without the link the newly built manual may be deleted by a concurrently running garbage collection (though admittedly that won't be too much of an issue here)
