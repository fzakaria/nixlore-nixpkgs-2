From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: stop wrapping ping with cap_net_raw
Date: Tue, 19 Sep 2023 15:36:46 +0000
Message-ID: <253764.rc1330332239@nixpkgs.nixlore.dev>
In-Reply-To: <253764.rc1320720732@nixpkgs.nixlore.dev>
References: <253764@nixpkgs.nixlore.dev> <253764.rc1320720732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253764#discussion_r1330332239
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1385,14 +1385,6 @@ in
> [...]
> -      ping = {
> -        owner = "root";
> -        group = "root";
> -        capabilities = "cap_net_raw+p";
> -        source = "${pkgs.iputils.out}/bin/ping";
> -      };
> -    };
>      security.apparmor.policies."bin.ping".profile = lib.mkIf config.security.apparmor.policies."bin.ping".enable (lib.mkAfter ''

done
