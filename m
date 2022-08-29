From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rust-motd: init
Date: Mon, 29 Aug 2022 21:41:42 +0000
Message-ID: <188812.rc957818975@nixpkgs.nixlore.dev>
In-Reply-To: <188812.rc957712919@nixpkgs.nixlore.dev>
References: <188812@nixpkgs.nixlore.dev> <188812.rc957712919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188812#discussion_r957818975
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -0,0 +1,92 @@
> [...]
> +    assertions = [
> +      { assertion = config.users.motd == null;
> +        message = ''
> +          `programs.rust-motd` is incompatible with `users.motd`!
> +        '';
> +      }
> +    ];
> +    systemd.services.rust-motd = {

This isn't a long-running process, but writes stuff once into a file. And this is triggered by the timer, correct.
