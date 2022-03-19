From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sat, 19 Mar 2022 10:01:52 +0000
Message-ID: <164016.rc830465841@nixpkgs.nixlore.dev>
In-Reply-To: <164016.rc829834273@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.rc829834273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830465841
X-GitHub-Login: bobvanderlinden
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

The units will just be available to `systemd --user`. This works the same as before. I doubt any NixOS user would want to add/remove someting to `upstreamUserUnits`. Unless they are developing NixOS itself. Same goes for `upstreamSystemUnits`.

I just reused the description from `upstreamSystemUnits`.

I'm thinking it might be best to add `internal = true;` and possibly `visible = false;` to this option.
