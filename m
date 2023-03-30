From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: start after network-online.target
Date: Thu, 30 Mar 2023 05:56:29 +0000
Message-ID: <223823.rc1152767679@nixpkgs.nixlore.dev>
In-Reply-To: <223823.patch.a180470959d4@nixpkgs.nixlore.dev>
References: <223823@nixpkgs.nixlore.dev> <223823.patch.a180470959d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223823#discussion_r1152767679
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -147,8 +147,8 @@ in
>  
>      systemd.services.k3s = {
>        description = "k3s service";
> -      after = [ "network.service" "firewall.service" ];
> -      wants = [ "network.service" "firewall.service" ];
> +      after = [ "network-online.target" "firewall.service" ];
> +      wants = [ "firewall.service" ];

```suggestion
      wants = [ "firewall.service" "network-online.target" ];
```

`man systemd.special`

> Units that strictly require a configured network connection should pull in network-online.target (via a Wants= type dependency) and order themselves after it.
