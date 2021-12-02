From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Thu, 02 Dec 2021 00:29:52 +0000
Message-ID: <146795.rc760674644@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc759584891@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc759584891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r760674644
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,28 @@
> [...]
> +        };
> +      };
> +
> +      # Unfortunately, it appears these paths are hard-coded in
> +      tmpfiles.rules = [
> +        "L+ /usr/bin/route - - - - ${pkgs.nettools}/bin/route"
> +        "L+ /usr/bin/ifconfig - - - - ${pkgs.nettools}/bin/ifconfig"
> +      ];

Hmm... I have [seen](https://github.com/NixOS/nixpkgs/blob/a640d8394f34714578f3e6335fc767d0755d78f9/nixos/modules/services/networking/unifi.nix#L175) some `systemd` hackery with [BindPaths](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#BindPaths=) before. Care to give that a try?
