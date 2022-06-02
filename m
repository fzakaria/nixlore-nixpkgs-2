From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 19:34:59 +0000
Message-ID: <173937.rc888345506@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888280100@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888280100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888345506
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn3.nix b/nixos/modules/services/networking/openvpn3.nix
> @@ -0,0 +1,34 @@
> [...]
> +      isSystemUser = true;
> +      group = "openvpn";
> +    };
> +
> +    users.groups.openvpn = {};
> +
> +    environment.systemPackages = with pkgs; [
> +      openvpn3

It does. `openvpn3` the package provides the user access to the CLI.

If you are asking whether the `service` should be providing the CLI, it shouldn't. But I think we just don't need a service here, plain and simple.
