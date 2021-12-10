From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: fix daemon cant find iptables in PATH
Date: Fri, 10 Dec 2021 11:29:02 +0000
Message-ID: <150023.rc766605899@nixpkgs.nixlore.dev>
In-Reply-To: <150023.patch.4d6cb6b4c8eb@nixpkgs.nixlore.dev>
References: <150023@nixpkgs.nixlore.dev> <150023.patch.4d6cb6b4c8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150023#discussion_r766605899
X-GitHub-Login: Mic92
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

And those libraries also work with our nftables-based firewall?
