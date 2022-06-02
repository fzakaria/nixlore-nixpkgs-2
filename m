From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:02:57 +0000
Message-ID: <173937.rc888245625@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888155329@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888155329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888245625
X-GitHub-Login: kravemir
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

I would prefer to do it in iterations. Also, I need non-permanent VPN connection, because it overrides some public sites that I want to access when not working on a project, that requires this VPN. So, NixOS options for this VPN would be useless for me. Don't know about other use cases.
