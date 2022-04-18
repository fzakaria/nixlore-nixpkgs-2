From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: init at 5.7.15
Date: Mon, 18 Apr 2022 23:29:08 +0000
Message-ID: <169120.rc852481741@nixpkgs.nixlore.dev>
In-Reply-To: <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
References: <169120@nixpkgs.nixlore.dev> <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169120#discussion_r852481741
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/data $out/bin
> +    cp -r umoria/data/* $out/data
> +    cp umoria/umoria $out/.umoria-unwrapped
> +
> +    mkdir -p $out/bin
> +    cat <<EOF >$out/bin/umoria
> +    #! ${gcc9Stdenv.shell} -e

Use `runtimeShell` instead.
