From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: ensure ipv4 forwarding is enabled
Date: Sat, 08 May 2021 17:40:22 +0000
Message-ID: <122099.rc628776604@nixpkgs.nixlore.dev>
In-Reply-To: <122099.patch.9317570735b6@nixpkgs.nixlore.dev>
References: <122099@nixpkgs.nixlore.dev> <122099.patch.9317570735b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122099#discussion_r628776604
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -150,6 +150,10 @@ in
>  
>    config = mkIf cfg.enable (mkMerge [{
>        boot.kernelModules = [ "bridge" "veth" ];
> +      boot.kernel.sysctl = {
> +        "net.ipv4.conf.all.forwarding" = mkOverride 99 true;
> +        "net.ipv4.conf.default.forwarding" = mkOverride 99 true;

https://docs.docker.com/network/bridge/#enable-forwarding-from-docker-containers-to-the-outside-world was the only upstream source I could find. I also checked by manually restarting docker after doing a system rebuild and comparing sysctl before and after and these two options are definitely set by docker on the host.

https://www.kernel.org/doc/Documentation/networking/ip-sysctl.txt specifies what they mean if anybody wants to read that.
