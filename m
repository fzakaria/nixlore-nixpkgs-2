From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hqplayerd: init
Date: Wed, 16 Jun 2021 18:31:03 +0000
Message-ID: <126798.rc652947072@nixpkgs.nixlore.dev>
In-Reply-To: <126798.rc651419603@nixpkgs.nixlore.dev>
References: <126798@nixpkgs.nixlore.dev> <126798.rc651419603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126798#discussion_r652947072
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/hqplayerd.nix b/nixos/modules/services/audio/hqplayerd.nix
> @@ -0,0 +1,62 @@
> [...]
> +      services.hqplayerd = {
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = pkgs.writeShellScript "hqplayerd-pre-start" ''
> +          # 2021-06-13
> +          # yes, this sucks. No, there's no way to get around it.
> +          # I've emailed the person who develops this asking for it to be
> +          # possible to set make it use `/var/lib` instead of `/var`.
> +          mkdir -p /var/hqplayer/{home,web}

Yeah, it's pretty unfortunate. I'm trying to contact the developer to better understand what permissions it needs.

I know it needs `audio` group perms, but it also likes to set it's own prio to realtime, but I don't think it knows how to use `rtkit` and thus the `root` requirement :/

I'm honestly more OK with it running as `root`, since I can still just shove it into a NixOS container, than with it polluting `/var/`.

Another day another cursed thing to package!
