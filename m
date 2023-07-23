From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Sun, 23 Jul 2023 22:37:41 +0000
Message-ID: <242467.rc1271570107@nixpkgs.nixlore.dev>
In-Reply-To: <242467.rc1262973156@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.rc1262973156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1271570107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/soft-serve/default.nix b/pkgs/servers/soft-serve/default.nix
> @@ -19,9 +19,16 @@ buildGoModule rec {
> [...]
> +  };
> +
>    postInstall = ''
>      wrapProgram $out/bin/soft \
> -      --prefix PATH : "${lib.makeBinPath [ git ]}"
> +      --prefix PATH : "${lib.makeBinPath [
> +        git
> +        bash # For commit hook

then that's actually fine
