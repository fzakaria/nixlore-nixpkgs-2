From: "vulcoes" <vulcoes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add ufetch-nixos package
Date: Sun, 05 Jul 2020 22:26:28 +0000
Message-ID: <91428.rc449925392@nixpkgs.nixlore.dev>
In-Reply-To: <91428.rc449909528@nixpkgs.nixlore.dev>
References: <91428@nixpkgs.nixlore.dev> <91428.rc449909528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91428#discussion_r449925392
X-GitHub-Login: vulcoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ufetch-nixos/default.nix b/pkgs/tools/misc/ufetch-nixos/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    cp ${src} $out
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tiny system info for NixOS";
> +    homepage = "https://gitlab.com/jschx/-/blob/master/ufetch-nixos";

Hey there, thanks!
There were a few reasons: `ufetch` at the time I submitted the PR was hardcoded to be the crux script, which I found confusing when I ran it on my machine. 
The source has a `#!/bin/sh` shebang in each script, which to my understanding breaks in NixOS so I modified it.
Lastly, I just didn’t know how to do it since it’s my first PR to a package manager, let alone NixOS. 

I can update that URL, no problem.
