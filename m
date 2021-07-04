From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: 2018-12-25 -> 2021-03-11
Date: Sun, 04 Jul 2021 11:27:40 +0000
Message-ID: <129227.rc663489337@nixpkgs.nixlore.dev>
In-Reply-To: <129227.rc663482660@nixpkgs.nixlore.dev>
References: <129227@nixpkgs.nixlore.dev> <129227.rc663482660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129227#discussion_r663489337
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -1,43 +1,41 @@
> [...]
>    patches = [ add-apocrypha add-install-target ];
>  
> -  makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> -  ];
> +  buildInputs = [ readline ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

I changed it simply because it's shorter.

But using `placeholder` is actually the better approach, because it doesn’t rely on variable expansion in Make.
See: https://discourse.nixos.org/t/generic-builder-minimal-autoconf-example/880/2

I reverted this change in the last force push.
