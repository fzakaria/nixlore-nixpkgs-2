From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: systemd hardening
Date: Sat, 04 Dec 2021 08:14:52 +0000
Message-ID: <148543.rc762400748@nixpkgs.nixlore.dev>
In-Reply-To: <148543.rc762370582@nixpkgs.nixlore.dev>
References: <148543@nixpkgs.nixlore.dev> <148543.rc762370582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148543#discussion_r762400748
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -98,17 +98,52 @@ in {
>          Type = "notify";
>          ExecStart = "${cfg.package}/bin/knotd --config=${configFile} --socket=${socketFile} ${concatStringsSep " " cfg.extraArgs}";
>          ExecReload = "${knot-cli-wrappers}/bin/knotc reload";
> -        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
> -        AmbientCapabilities = "CAP_NET_BIND_SERVICE CAP_SETPCAP";
> -        NoNewPrivileges = true;
>          User = "knot";
> +        Group = "knot";

I filed #148555 as a followup, this sounds like something that could have been prevented.
