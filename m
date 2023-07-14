From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/soft-serve: init
Date: Fri, 14 Jul 2023 16:11:00 +0000
Message-ID: <242467.rc1263904654@nixpkgs.nixlore.dev>
In-Reply-To: <242467.rc1262973156@nixpkgs.nixlore.dev>
References: <242467@nixpkgs.nixlore.dev> <242467.rc1262973156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242467#discussion_r1263904654
X-GitHub-Login: dadada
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

Sure, patching the shebang would generally be preferred, but look at how the hook it is defined https://github.com/charmbracelet/soft-serve/blob/7cd0583487cd9573270d2dc0c1700a6839ac1601/server/hooks/hooks.go#L121 

This is not as simple as path-shebangs, but would involve patching or sed'ing of the linked source file.

More importantly, I'm not sure if the hook will then still work after the substituted path is garbage-collected, since the template seems to be used for writing hooks to the data directory / the directory of the server-side repo.

This might also be why git is added in a similar way?
