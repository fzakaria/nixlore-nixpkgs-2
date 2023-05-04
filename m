From: "rogarb" <rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hexdiff: init at unstable-2018-01-24
Date: Thu, 04 May 2023 17:04:43 +0000
Message-ID: <227971.rc1185284730@nixpkgs.nixlore.dev>
In-Reply-To: <227971.rc1185260746@nixpkgs.nixlore.dev>
References: <227971@nixpkgs.nixlore.dev> <227971.rc1185260746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227971#discussion_r1185284730
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexdiff/default.nix b/pkgs/tools/misc/hexdiff/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ${stdenv.cc.targetPrefix}cc -o hexdiff hexdiff.c

I'm not sure if it's the right way to do it but I amended the last commit locally with your change and force pushed it to my branch, so there's only one commit for the new package (last time I messed up with rebasing and threw all my commits away "^^).
