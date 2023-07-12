From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:37 +0000
Message-ID: <243062.rc1261628607@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628607
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # The HTTP server needs to continuously serve from a single directory.
> +  # So after each build, the contents of the result directory are copied
> +  # to another directory for the server to serve from.
> +  # Using rsync here, instead of `cp`, to get as close to an atomic
> +  # copying of the entire directory as possible. `--delay-updates` should
> +  # also go towards that.
> +  build_and_copy = pkgs.writeShellScriptBin "build_and_copy" ''
> +    ${buildCommand}

these scripts are bare, no `set -e` or anything. that'll make all error non-fatal, which is not good for the initial build and potentially very confusing for subsequent builds. ideally we'd even inject a "rebuild error" overlay in the served site if this command fails.
