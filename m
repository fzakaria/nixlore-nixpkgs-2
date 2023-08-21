From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Mon, 21 Aug 2023 02:19:32 +0000
Message-ID: <250356.rc1299509884@nixpkgs.nixlore.dev>
In-Reply-To: <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.patch.6843a398fac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1299509884
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
> @@ -0,0 +1,79 @@
> [...]
> +    systemd.services.timetagger = {
> +      description = "Timetagger server";
> +      wants = [ "network-online.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [
> +        "network.target"
> +        "network-online.target"
> +      ];

Usually, a server does not need network-online.**target** (there is no network-online.**service**), see `man systemd.special`.

```suggestion
      wantedBy = [ "multi-user.target" ];
      after = [ "network.target" ];
```
