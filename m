From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 12:54:42 +0000
Message-ID: <153825.rc780245713@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780206953@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780206953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780245713
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +    systemd.services.teleport = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.teleport}/bin/teleport start" +
> +          optionalString (length cmdlineArgs != 0) (" \\\n  " +
> +            concatStringsSep " \\\n  " cmdlineArgs);

a pure copy-paste from the kubelet module
