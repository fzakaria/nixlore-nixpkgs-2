From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 23:05:10 +0000
Message-ID: <119719.rc623457593@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623457593
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

My approach has been to write the generated configs via`pkgs.writeText`, and copy them over (caution: permissions) to a common seafile state directory at each preExec, see https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/mod-seafile-server.nix#L302
