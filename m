From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:03:56 +0000
Message-ID: <136039.rc725660980@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc722317458@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc722317458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r725660980
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = "Prowlarr";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;

Hey @mweinelt, I'll have to look into this, since I have no idea what those do :smile: I will note that I'm following the convention used by the other *arr apps in `nixpkgs`. For example, they all use `dataDir`, `tmpfiles`, etc:
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/radarr.nix#L14-L18
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/radarr.nix#L41-L43
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/sonarr.nix#L13-L17
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/sonarr.nix#L42-L44
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/lidarr.nix#L13-L17
- https://github.com/NixOS/nixpkgs/blob/1512ec8656e77eb5931f7bb5ee0a31681f037e95/nixos/modules/services/misc/lidarr.nix#L53-L55

Would it be better to update all of these together for consistency?
