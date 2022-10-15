From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Sat, 15 Oct 2022 21:04:58 +0000
Message-ID: <189807.rc996354764@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r996354764
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -26,11 +26,22 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace "/sbin/ping6" "${iputils}/bin/ping"
>    '';
>  
> +  buildInputs = [ pkgs.makeWrapper ];
> +  
> +  postFixup = ''
> +  makeWrapper ${pkgs.nodejs}/bin/node $out/bin/uptime-kuma-server \

indentation is wrong
