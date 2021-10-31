From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:00:55 +0000
Message-ID: <144037.rc739888796@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887358@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739888796
X-GitHub-Login: unclechu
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

Why?

1. Removing `set -eu` will allow to silently fail for `mkdir`.
2. While we technically can say that `$src` and `$out` have predictable content I take safety-first approach in Bash by default. Interpolating any random values can be interpreted as options by those commands.
