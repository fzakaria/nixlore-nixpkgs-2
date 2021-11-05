From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 16:34:27 +0000
Message-ID: <144037.rc743813857@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887358@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743813857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    phases = [ "installPhase" ];
> +
> +    installPhase = ''
> +      set -eu || exit
> +      mkdir -p -- "$out"/assets
> +      cp -- "$src"/assets/* "$out"/assets
> +    '';

nix already does set -e and $out is never empty or everything will fall apart. Also we control $out and the builds are sandboxed so nothing can happen anyway.

> While we technically can say that $src and $out have predictable content

It is guaranteed to be a path to the nix store in the sandbox if the build system or the derivation is not changing it but it can't point to any arbitrary path anyway.
