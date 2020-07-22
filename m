From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildGoModule: allow modSha256
Date: Wed, 22 Jul 2020 07:02:46 +0000
Message-ID: <93624.rc458577499@nixpkgs.nixlore.dev>
In-Reply-To: <93624.rc458574286@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev> <93624.rc458574286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624#discussion_r458577499
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/aerc/default.nix b/pkgs/applications/networking/mailreaders/aerc/default.nix
> @@ -13,21 +13,8 @@ buildGoModule rec {
> [...]
> -  overrideModAttrs = (_: {
> -      postBuild = ''
> -      cp -r --reflink=auto ${libvterm}/libvterm vendor/github.com/ddevault/go-libvterm
> -      cp -r --reflink=auto ${libvterm}/encoding vendor/github.com/ddevault/go-libvterm
> -      '';
> -    });
> +  vendorSha256 = null;
> +  modSha256 = "0nnf873cx91jh7nvfdznf83s4g8sk9xliaia9vm0f5snd5s2r131";

Vendoring missing files.
