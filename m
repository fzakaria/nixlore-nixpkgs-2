From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wasabibackend: init 1.1.11.1
Date: Thu, 18 Jun 2020 12:52:49 +0000
Message-ID: <90884.rc442202478@nixpkgs.nixlore.dev>
In-Reply-To: <90884.rc442192733@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev> <90884.rc442192733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884#discussion_r442202478
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
> @@ -0,0 +1,145 @@
> [...]
> +				''}
> +				chmod ug+w ${cfg.dataDir}/.walletwasabi/backend/Config.json
> +      '';
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = "${pkgs.wasabibackend}/bin/WasabiBackend";
> +      };

I tried with `DynamicUser` but sadly the Wasabi backend did not like that, as it is checking for a system user. This piece of software has a long way to go. For example it requires write access to the config file etc. I will check what other enforcement it can work with.
