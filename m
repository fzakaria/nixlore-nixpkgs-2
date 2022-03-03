From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Thu, 03 Mar 2022 22:36:10 +0000
Message-ID: <162535.rc819119552@nixpkgs.nixlore.dev>
In-Reply-To: <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.patch.a60ab35dd653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r819119552
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d /var/lib/pacemaker 0700 hacluster pacemaker -"
> +      "d /var/lib/pacemaker/cib 0700 hacluster pacemaker -"
> +      "d /var/lib/pacemaker/pengine 0700 hacluster pacemaker -"
> +    ];
> +
> +    # see ${pacemaker.src}/daemons/pacemakerd/pacemaker.service.in
> +    systemd.services.pacemaker = {

Looks like upstream provides a pretty good service already. Should we just use it via `systemd.packages`?

https://github.com/ClusterLabs/pacemaker/blob/main/daemons/pacemakerd/pacemaker.service.in
