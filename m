From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Mon, 17 Jul 2023 21:50:34 +0000
Message-ID: <215247.rc1265938258@nixpkgs.nixlore.dev>
In-Reply-To: <215247.patch.be333da51f45@nixpkgs.nixlore.dev>
References: <215247@nixpkgs.nixlore.dev> <215247.patch.be333da51f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215247#discussion_r1265938258
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/evdevremapkeys.nix b/nixos/modules/services/misc/evdevremapkeys.nix
> @@ -0,0 +1,58 @@
> [...]
> +      isSystemUser = true;
> +    };
> +    systemd.services.evdevremapkeys = {
> +      description = "evdevremapkeys";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        let
> +          format = pkgs.formats.yaml { };

You can define this at the top of the file because you use it in multiple places, if you want.
