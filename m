From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/litestream: init
Date: Fri, 09 Jul 2021 16:11:47 +0000
Message-ID: <129468.rc667063104@nixpkgs.nixlore.dev>
In-Reply-To: <129468.rc665821867@nixpkgs.nixlore.dev>
References: <129468@nixpkgs.nixlore.dev> <129468.rc665821867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129468#discussion_r667063104
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/litestream.nix b/nixos/modules/services/network-filesystems/litestream.nix
> @@ -0,0 +1,57 @@
> [...]
> +    systemd.services.litestream = {
> +      description = "Litestream";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "networking.target" ];
> +      script = ''
> +        exec ${cfg.package}/bin/litestream replicate
> +      '';
> +      serviceConfig = {

Ah, yes that makes sense. I'll have to think about this :thinking: 

One option **might** be to add a `user` and `group` option to the `litestream` service and allow users to specify `root` if they plan to work with a number of different services, or maybe run it as the `grafana` user if it will only be replicating the `grafana` database...

I bet @mweinelt would have something smart to say here...
