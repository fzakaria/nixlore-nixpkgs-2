From: "bmath-nyc" <bmath-nyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add knob to synergy-client service for client side tls support
Date: Fri, 12 Nov 2021 23:08:42 +0000
Message-ID: <145685.rc748633787@nixpkgs.nixlore.dev>
In-Reply-To: <145685.rc748620338@nixpkgs.nixlore.dev>
References: <145685@nixpkgs.nixlore.dev> <145685.rc748620338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145685#discussion_r748633787
X-GitHub-Login: bmath-nyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -42,6 +42,13 @@ in
>            type = types.bool;
>            description = "Whether the Synergy client should be started automatically.";
>          };
> +        tls = {
> +          enable = mkOption {
> +            type = types.bool;
> +            default = false;

Well, iirc the server side of the encryption requires a license key to turn on.  I went with false as default to keep from changing the out-of-the-box behavior.  I'm open to either approach.
