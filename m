From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/elasticsearch: fix crashes on large datanodes
Date: Thu, 27 Jan 2022 03:25:39 +0000
Message-ID: <153596.rc793224885@nixpkgs.nixlore.dev>
In-Reply-To: <153596.rc785469028@nixpkgs.nixlore.dev>
References: <153596@nixpkgs.nixlore.dev> <153596.rc785469028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153596#discussion_r793224885
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -163,6 +175,8 @@ in
>          User = "elasticsearch";
>          PermissionsStartOnly = true;
>          LimitNOFILE = "1024000";
> +        Restart = "always";
> +        TimeoutStartSec = "infinity";

Why do you insist on an arbitrary limit here?
I'll reiterate the reason for why infinity is the right value, in case you missed it in my previous comment.
- A timeout of infinity most closely resembles the behavior of elasticsearch in upstream packages
- Killing an elasticsearch process after an arbitrary timeout is:
    - incorrect behavior if the timeout is too small
    - pointless if it's large

Also, infinite startup timeouts are not unprecedented in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/ae5361fa1b3aefe862b843133901667444389f3e/nixos/modules/virtualisation/cri-o.nix#L157
https://github.com/NixOS/nixpkgs/blob/cdc93e847d34da9929078d24da3645dc64ca8e92/nixos/modules/virtualisation/oci-containers.nix#L314
https://github.com/NixOS/nixpkgs/blob/cdc93e847d34da9929078d24da3645dc64ca8e92/nixos/modules/services/networking/consul.nix#L193
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/misc/gitlab.nix#L1127
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/system/cloud-init.nix#L120
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/system/cloud-init.nix#L138
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/system/cloud-init.nix#L154
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/system/cloud-init.nix#L170
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/monitoring/apcupsd.nix#L183
https://github.com/NixOS/nixpkgs/blob/784509f662934bd8abf457280df3f586806ab315/nixos/modules/services/web-apps/discourse.nix#L807

If infinity being too long is just a matter of your personal taste, there is nothing more to discuss. If not, please mention why infinite timeout is a problem in this module but not in any of the above.
