From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Sun, 09 Jan 2022 10:32:59 +0000
Message-ID: <154124.rc780763018@nixpkgs.nixlore.dev>
In-Reply-To: <154124.patch.51967ca77a23@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev> <154124.patch.51967ca77a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#discussion_r780763018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -29,8 +29,10 @@ let
>    configFile = if (cfg.configFile != null) then cfg.configFile else configFile';
>  
>    preStart = ''
> -    install ${configFile} /run/${RuntimeDirectory}/ddclient.conf
> -    ${lib.optionalString (cfg.configFile == null) (if (cfg.passwordFile != null) then ''
> +    install --owner ddclient -m600 ${configFile} /run/${RuntimeDirectory}/ddclient.conf

This mainly avoids warnings but should have not be strictly necessary.
