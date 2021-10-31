From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 23:49:51 +0000
Message-ID: <144037.rc739894303@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887358@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739894303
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

@SuperSandro2000 I removed `set` flags and instead added `|| exit` patterns at the end of the commands so the errors are not get swiped under the carpet and getting you broken derivation builds. Though since `set -u` went away no typos in the variable names are checked.
