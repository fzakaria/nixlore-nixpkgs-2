From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pacemaker: updates to allow ocf:heartbeat:IPaddr2 to function
Date: Fri, 29 Dec 2023 21:39:54 +0000
Message-ID: <208298.rc1438417995@nixpkgs.nixlore.dev>
In-Reply-To: <208298.rc1437308532@nixpkgs.nixlore.dev>
References: <208298@nixpkgs.nixlore.dev> <208298.rc1437308532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208298#discussion_r1438417995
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

Ok so its not "technically" needed but what can happen is if the main daemon running as root saves the current configuration in the event of a separate node failure, the pengine backup could get saved as root and not pacemaker and causes pacemaker to die when it tries to start and read the prior configuration after fork() in one of the children processes.

I can't seem to get it to replicate though so maybe it was a bug in earlier versions? But basically that was the rationale its less systemd and more the interaction of the daemon and its children that run as the hacluster user. I could swap it to just be a find and to find any non user owned files in the state dir and chown only those this is a bit sledgehammery.
