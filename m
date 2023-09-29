From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:40:08 +0000
Message-ID: <258012.rc1341735591@nixpkgs.nixlore.dev>
In-Reply-To: <258012.rc1341723391@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.rc1341723391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341735591
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,90 @@
> [...]
> +        type = types.str;
> +      };
> +
> +      openFirewall = mkOption {
> +        description = "Open ports in the firewall for the Audiobookshelf web interface.";
> +        default = false;
> +        type = types.bool;
> +      };

Beginners can read the documentation :-), `services.nginx.virtualHosts.<name>.locations."/".proxyPass = "http://127.0.0.1:<port>";` appears in multiple places.

We have multiple examples of setting-up Nginx for simple port forwarding.

There's no complex configuration to be done (websockets, sub-paths, PHP, auth, etc...), I don't think adding an option is necessary.
