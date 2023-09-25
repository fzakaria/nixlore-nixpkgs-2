From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Mon, 25 Sep 2023 10:59:32 +0000
Message-ID: <254647.rc1335727243@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1335715516@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1335715516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1335727243
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -492,6 +543,30 @@ in {
> [...]
> +      before = [ "network-online.target" ];
> +      script = let
> +        path = id: "/run/NetworkManager/system-connections/${id}.nmconnection";
> +      in ''
> +        mkdir -p /run/NetworkManager/system-connections
> +      '' + lib.concatMapStringsSep "\n"
> +        (profile: ''
> +          ${pkgs.envsubst}/bin/envsubst -i ${ini.generate (lib.escapeShellArg profile.n) profile.v} > ${path (lib.escapeShellArg profile.n)}

Yes, exactly, this is what I meant and I think it's good to mention it :-)
