From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:25:19 +0000
Message-ID: <173937.rc888264130@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888155329@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888155329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888264130
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +let
> +  cfg = config.services.openvpn3;
> +in
> +{
> +  ###### interface
> +
> +  options.services.openvpn3.client = {
> +    enable = mkEnableOption "openvpn3 client. It might override your DNS servers; if that causes you problems, look into \"--dns-setup-disabled true\" or \"--dns-fallback-google true\" options in \"openvpn3 config-manage\" command";

> I would prefer to do it in iterations. 

Yeah, likewise.
An interesting consideration, though, is that we already have `services.openvpn.servers`. I think it would be better to allow it to be used with `openvpn3-linux` backend instead of creating a new service from scratch. I will be looking into how that goes.
> So, NixOS options for this VPN would be useless for me.

Same here. My VPN connection uses a one-time authentication code as a password, so I can't really autostart it anyway.
> Up to you. Maybe it could be a home-manager module since it's `~/.openvpn3` and not `/etc/openvpn3`.

Yes, I think it would be best. It really is a user-scoped feature, so in HM it goes.
