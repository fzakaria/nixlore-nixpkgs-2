From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: init at 0.17.1
Date: Tue, 18 Aug 2020 01:44:18 +0000
Message-ID: <89106.rc471865823@nixpkgs.nixlore.dev>
In-Reply-To: <89106.rc432091865@nixpkgs.nixlore.dev>
References: <89106@nixpkgs.nixlore.dev> <89106.rc432091865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89106#discussion_r471865823
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservice-irc.nix b/nixos/modules/services/misc/matrix-appservice-irc.nix
> @@ -0,0 +1,121 @@
> [...]
> +      description = "The port to listen on";
> +      default = 8009;
> +    };
> +
> +    needBindingCap = mkOption {
> +      type = bool;
> +      description = "Whether the daemon needs to bind to ports less than 1024 (e.g. for the ident service)";
> +      default = false;

No, because the option is unrelated to `cfg.port`. It's required when matrix-appservice-irc is supposed to run an identd server on 113/tcp. I wonder if we can get rid of this option however by parsing the configuration.

https://github.com/matrix-org/matrix-appservice-irc/blob/master/config.sample.yaml#L367-L384
