From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/libinput: separate settings by mouse/touchpad
Date: Wed, 13 Jan 2021 07:29:14 +0000
Message-ID: <108909.rc556311830@nixpkgs.nixlore.dev>
In-Reply-To: <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
References: <108909@nixpkgs.nixlore.dev> <108909.patch.cd15b3a30a6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108909#discussion_r556311830
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -185,14 +180,63 @@ in {
> [...]
>        };
> -
>      };
> 
> +    mkX11ConfigForDevice = deviceType: matchIs: ''
> +        Identifier "libinput ${deviceType} configuration"
> +        MatchDriver "libinput"
> +        MatchIs${matchIs} "${xorgBool true}"

Personal preference style nit (i.e. ignore if you disagree): since this is constant, I think I'd prefer writing literal "on" here rather than adding this level of indirection and cognitive overhead.
