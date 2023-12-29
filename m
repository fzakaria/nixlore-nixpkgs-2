From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pacemaker: updates to allow ocf:heartbeat:IPaddr2 to function
Date: Fri, 29 Dec 2023 20:49:32 +0000
Message-ID: <208298.rc1438407215@nixpkgs.nixlore.dev>
In-Reply-To: <208298.rc1437308532@nixpkgs.nixlore.dev>
References: <208298@nixpkgs.nixlore.dev> <208298.rc1437308532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208298#discussion_r1438407215
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/pacemaker/default.nix b/nixos/modules/services/cluster/pacemaker/default.nix
> @@ -43,7 +43,9 @@ in
>      systemd.packages = [ cfg.package ];
>      systemd.services.pacemaker = {
>        wantedBy = [ "multi-user.target" ];
> +      path = [ pkgs.coreutils pkgs.iproute2 pkgs.ocf-resource-agents ];
>        serviceConfig = {
> +        ExecStartPost = "${pkgs.coreutils}/bin/chown -R hacluster:pacemaker /var/lib/pacemaker";

I can't recall been a year let me see if its still needed,could be detritus from testing.
