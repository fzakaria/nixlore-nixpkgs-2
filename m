From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add a warning for underscores in hostname
Date: Sat, 20 Nov 2021 14:36:47 +0000
Message-ID: <146709.rc753681038@nixpkgs.nixlore.dev>
In-Reply-To: <146709.patch.2077956e7813@nixpkgs.nixlore.dev>
References: <146709@nixpkgs.nixlore.dev> <146709.patch.2077956e7813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146709#discussion_r753681038
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -417,7 +417,11 @@ in
>          network node hostname (uname --nodename) the option
>          boot.kernel.sysctl."kernel.hostname" can be used as a workaround (but
>          the 64 character limit still applies).
> +
> +        WARNING: Do not use underscores(_).

Not sure if this really helps because according to the description underscores are not allowed anyway (it's an undocumented "feature"). But who knows maybe it'll help someone.

But something like: `WARNING: Do not use underscores (_) or you might run into unexpected issues (depending on the software that you use).` might make it more clear.
