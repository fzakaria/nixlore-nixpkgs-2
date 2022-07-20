From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:33:19 +0000
Message-ID: <162484.rc925756408@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892836176@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892836176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925756408
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      domain = lib.mkOption {
> +        type = lib.types.str;
> +        default = "example.com";
> +        description = ''The domain keter will bind to'';
> +      };
> +
> +      # these won't work with standard nix options because they have
> +      # to be put in a tarball, so we use a runtime script to load settings.

Maybe I meant passing it in as an environment variable to the derivation? The idea is that these get loaded and logged (hence public), 
I'm not sure why this wouldn't work with setting it in the executable either.
The secret script will use cat to load environment variables so they don't end up in the nix store, so I'm quite sure that's neccisary. 

I just deleted this comment because I don't understand it either.
