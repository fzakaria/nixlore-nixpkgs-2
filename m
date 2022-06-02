From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:12:36 +0000
Message-ID: <173937.rc888253922@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888155329@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888155329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888253922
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

> I guess the question remains if it should be done now or can be done at a later stage. I personally think it's fine to add it a bit later down the line, perhaps in a separate PR.

Up to you. Maybe it could be a home-manager module since it's `~/.openvpn3` and not `/etc/openvpn3`.
