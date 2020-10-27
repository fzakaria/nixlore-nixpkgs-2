From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shiori: harden service with systemd
Date: Tue, 27 Oct 2020 21:58:01 +0000
Message-ID: <99408.rc513057561@nixpkgs.nixlore.dev>
In-Reply-To: <99408.rc512656309@nixpkgs.nixlore.dev>
References: <99408@nixpkgs.nixlore.dev> <99408.rc512656309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99408#discussion_r513057561
X-GitHub-Login: aanderse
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

Not much more of an advantage in this case, aside from what you said. In general using attribute sets over lists allows greater ability to override of course, so I favour that.

Like I said though, either way works.
