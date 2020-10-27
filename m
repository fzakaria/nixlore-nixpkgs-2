From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shiori: harden service with systemd
Date: Tue, 27 Oct 2020 16:44:00 +0000
Message-ID: <99408.rc512854586@nixpkgs.nixlore.dev>
In-Reply-To: <99408.rc512656309@nixpkgs.nixlore.dev>
References: <99408@nixpkgs.nixlore.dev> <99408.rc512656309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99408#discussion_r512854586
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -39,9 +39,57 @@ in {
>  
>        serviceConfig = {
>          ExecStart = "${package}/bin/shiori serve --address '${address}' --port '${toString port}'";
> +
>          DynamicUser = true;
> -        Environment = "SHIORI_DIR=/var/lib/shiori";
> +        Environment = [ "SHIORI_DIR=/var/lib/shiori" ];

I don't mind changing it. Out of curiosity though, is there an advantage to doing it this way, apart from allowing other modules to easily access it?
