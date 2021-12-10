From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: fix daemon cant find iptables in PATH
Date: Fri, 10 Dec 2021 12:04:53 +0000
Message-ID: <150023.rc766626262@nixpkgs.nixlore.dev>
In-Reply-To: <150023.rc766605899@nixpkgs.nixlore.dev>
References: <150023@nixpkgs.nixlore.dev> <150023.rc766605899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150023#discussion_r766626262
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -32,21 +33,25 @@ buildGoModule rec {
>  
>    modRoot = "daemon";
>  
> +  vendorSha256 = "sha256-LMwQBFkHg1sWIUITLOX2FZi5QUfOivvrkcl9ELO3Trk=";
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +
> +  buildInputs = [ libnetfilter_queue libnfnetlink ];

Tested it in a VM with nixos-shell and on my system and applications are blocked until explicitly allowed, so it seems to work :)
