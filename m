From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Sat, 28 Jan 2023 18:06:58 +0000
Message-ID: <211169.rc1089786870@nixpkgs.nixlore.dev>
In-Reply-To: <211169.rc1074035882@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.rc1074035882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1089786870
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

I've checked both the networkd and NetworkManager module more carefully again, and it seems to me like it is already possible for both to enable mdns per network/connection. The section I referenced for networkd above was for the global network options, the per-network one has a field for mdns already.
@raphaelr do you believe this PR needs any more work in that direction? If so, what in particular?
The LLMNR option also does not document the need to enable per-network for it to work, so I also dropped that part when copying the documentation from the [resolved.conf docs](https://www.freedesktop.org/software/systemd/man/resolved.conf.html).
I've changed the default value back to `true` with c99bf5e68c355d6e21c46d77f063ca9d459152e6
