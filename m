From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Fri, 18 Mar 2022 09:36:47 +0000
Message-ID: <164016.rc829834273@nixpkgs.nixlore.dev>
In-Reply-To: <164016.patch.397b8257a0f9@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.patch.397b8257a0f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r829834273
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
> @@ -0,0 +1,157 @@
> [...]
> +    };
> +
> +    systemd.additionalUpstreamUserUnits = mkOption {
> +      default = [];
> +      type = types.listOf types.str;
> +      example = [];
> +      description = ''
> +        Additional user units shipped with systemd that shall be enabled.

For which user(s) will these be enabled? All users that have a login session?

If we trace its usages, I can see they should end up as files in `/etc/systemd/user`, alongside with all the ones in the static `upstreamUserUnits` list, but it probably shouldn't hurt to write this down, and refer to the appropriate systemd manpage.
