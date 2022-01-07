From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 14:03:36 +0000
Message-ID: <153825.rc780281766@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780277561@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780277561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780281766
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    };
> +  };
> +
> +  config = mkIf config.services.teleport.enable {
> +    environment.systemPackages = [ pkgs.teleport ];
> +
> +    systemd.services.teleport = {

There are certain conditions when we `can` run as non-root, those are very limited use cases and imply some limitations (for example if we run `teleport` as non-root user we can't use `teleport/tsh` to ssh to _itself_ - ssh needs `root`). Adding ability to switch user in the module will require a complexity of different assertions. Thant makes it more complicated and fragile.
