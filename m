From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: append ccid as a plugin
Date: Fri, 30 Jun 2023 15:53:31 +0000
Message-ID: <240744.rc1248023643@nixpkgs.nixlore.dev>
In-Reply-To: <240744.patch.8079c9ac6027@nixpkgs.nixlore.dev>
References: <240744@nixpkgs.nixlore.dev> <240744.patch.8079c9ac6027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240744#discussion_r1248023643
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -56,6 +55,8 @@ in
>      environment.systemPackages = [ package ];
>      systemd.packages = [ (getBin package) ];
>  
> +    services.pcscd.plugins = [ pkgs.ccid ];

what is the rationale for not `lib.mkDefault`? wouldn't list merge?
