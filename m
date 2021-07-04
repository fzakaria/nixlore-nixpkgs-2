From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kjv: 2018-12-25 -> 2021-03-11
Date: Sun, 04 Jul 2021 10:32:37 +0000
Message-ID: <129227.rc663482660@nixpkgs.nixlore.dev>
In-Reply-To: <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
References: <129227@nixpkgs.nixlore.dev> <129227.patch.6461cc71c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129227#discussion_r663482660
X-GitHub-Login: jtobin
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

I recall being instructed to use `${placeholder "out"}` here.  Is there a reason to change it?
