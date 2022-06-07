From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Tue, 07 Jun 2022 12:22:07 +0000
Message-ID: <173937.rc891148842@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888155329@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888155329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r891148842
X-GitHub-Login: ckiee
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

> >   Yes, I think it would be best. It really is a user-scoped feature, so in HM it goes.
>
> we can't rely on home-manager to properly implement services.

That home-manager module would be a future addon. We aren't really relying on it, it's just a nice-to-have for more declarative configuration that won't work for everyone. (see above)
