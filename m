From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Fri, 23 Apr 2021 12:30:03 +0000
Message-ID: <119914.rc619181082@nixpkgs.nixlore.dev>
In-Reply-To: <119914.patch.7ff0ccc324a2@nixpkgs.nixlore.dev>
References: <119914@nixpkgs.nixlore.dev> <119914.patch.7ff0ccc324a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914#discussion_r619181082
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
> @@ -6,21 +6,19 @@ let
> [...]
> -      description = "vnstat daemon user";
> -      home = "/var/lib/vnstat";
> -      createHome = true;
> +
> +    environment.systemPackages = [ pkgs.vnstat ];
> +
> +    users = {
> +      groups.vnstatd.members = [ "vnstatd" ];

Usually this is written as
```
users.users.vnstatd.extraGroups = [ "vnstatd" ];
users.groups.vnstatd = {};
```

I had assumed the two to be equivalent, but given your findings maybe `userss.groups.vnstatd.members` doesn't set the **primary** group but adds as a secondary? I'm sorry, I don't have the time to dig into this at the moment...

Additionally, you should add `systemd.services.vnstat.serviceConfig.Group = "vnstatd";`.
