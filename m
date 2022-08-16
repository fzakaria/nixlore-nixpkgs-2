From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 14:33:13 +0000
Message-ID: <186917.rc946857805@nixpkgs.nixlore.dev>
In-Reply-To: <186917.rc946774153@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.rc946774153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946857805
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/vosk.nix b/nixos/modules/services/audio/vosk.nix
> @@ -0,0 +1,89 @@
> [...]
> +      type = types.package;
> +      default = pkgs.vosk-server;
> +      defaultText = literalExpression "pkgs.vosk-server";
> +      description = "The package to use for the Vosk server.";
> +    };
> +    interface = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

`0.0.0.0` is the upstream default, which is why I copied it. Because there is a firewall active by default on NixOS, there should be no security issues with keeping that default. Also, many other services are listening on all interfaces by default. Is there a reason why this service in particular should only listen on localhost?
