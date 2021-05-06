From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 08:52:14 +0000
Message-ID: <121895.rc627210360@nixpkgs.nixlore.dev>
In-Reply-To: <121895.rc627191017@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.rc627191017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627210360
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,84 @@
> [...]
> +      nameValuePair "6tunnel-${toString tunnel.port}" {
> +        description = "6tunnel from ${toString tunnel.port} to ${tunnel.host}";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        serviceConfig = {
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +          User = user;

> `Group` should be set as well.

Can I just set it to `nogroup`?

> Is there any reason to make the user configurable and not use `DynamicUser`?

IIRC, if you want to port to ports lower than some number (I'm unsure which one), you'd need root privileges, don't you?
`DynamicUser` is actually a great concept, I didn't know it existed. Thanks!
