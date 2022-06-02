From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 17:18:35 +0000
Message-ID: <173937.rc888200517@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888155329@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888155329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888200517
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

I think the general workflow for OpenVPN consists of getting your hands on a config file, which you'd then `openvpn3 config-import`, and then use it. `openvpn3 config-manage` isn't a replacement for a config file: you still need to have a config file, and `openvpn3 config-manage` just lets you override some common options.

As I understand it, an OpenVPN3 config file should just work out of the box, and everything you'd have to manage by yourself would be command-line flags. In other words, I don't think there's much to manage with NixOS.

About a startup option: that sounds pretty nice. Apparently, there's already an official solution for that: https://openvpn.net/blog/openvpn-3-linux-and-auth-user-pass/
I guess the question remains if it should be done now or can be done at a later stage. I personally think it's fine to add it a bit later down the line, perhaps in a separate PR.
