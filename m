From: "j4m3s-s" <j4m3s-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Mon, 23 May 2022 21:59:16 +0000
Message-ID: <173937.rc879897359@nixpkgs.nixlore.dev>
In-Reply-To: <173937.r982387855@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.r982387855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r879897359
X-GitHub-Login: j4m3s-s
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
> +    enable = mkEnableOption "Whether to enable openvpn3 client. It might override your DNS servers; if that causes you problems, look into \"--dns-setup-disabled true\" or \"--dns-fallback-google true\" options in \"openvpn3 config-manage\" command";

No need for the `Whether to enable" since it's already in mkEnableOption
