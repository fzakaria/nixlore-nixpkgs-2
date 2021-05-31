From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Mon, 31 May 2021 02:11:00 +0000
Message-ID: <108055.rc642170501@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc641867030@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc641867030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r642170501
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,107 @@
> [...]
> +        message = "pihole-ftl conflicts with dnsmasq";
> +      }
> +    ];
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${stateDir} 0700 pihole pihole - -"
> +      "L+ ${confFile} - - - - ${confText}"
> +      "f ${logFile} 0700 pihole pihole - -"

I saw a number of mentions about log rotation, so maybe the old files need to be deleted. NixOS has a module for that, if needed.
