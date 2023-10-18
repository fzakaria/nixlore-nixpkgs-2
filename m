From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarball: generate packages.json with --out-path
Date: Wed, 18 Oct 2023 21:23:45 +0000
Message-ID: <220462.rc1364557807@nixpkgs.nixlore.dev>
In-Reply-To: <220462.patch.ef4b66b65e61@nixpkgs.nixlore.dev>
References: <220462@nixpkgs.nixlore.dev> <220462.patch.ef4b66b65e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220462#discussion_r1364557807
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -64,7 +64,7 @@ pkgs.releaseTools.sourceTarball {
>      echo "generating packages.json"
>      mkdir -p $out/nix-support
>      echo -n '{"version":2,"packages":' > tmp
> -    nix-env -f . -I nixpkgs=$src -qa --meta --json --show-trace --arg config 'import ${./packages-config.nix}' "''${opts[@]}" >> tmp
> +    nix-env -f . -I nixpkgs=$src -qa --meta --json --out-path --show-trace --arg config 'import ${./packages-config.nix}' "''${opts[@]}" >> tmp

Sad to see `nix-env` is still alive :). Looks good to me overall, but I don't feel confident to merge this, as I don't understand what it does. Did you find docs for this option?
