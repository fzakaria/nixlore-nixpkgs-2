From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/overseerr: init at 1.32.5
Date: Wed, 29 Nov 2023 23:33:19 +0000
Message-ID: <232915.rc1409989986@nixpkgs.nixlore.dev>
In-Reply-To: <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
References: <232915@nixpkgs.nixlore.dev> <232915.patch.a26f1ceb013d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232915#discussion_r1409989986
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,62 @@
> [...]
> +with lib;
> +let
> +  cfg = config.services.overseerr;
> +in
> +{
> +  meta.maintainers = [ ];
> +
> +  options.services.overseerr = {

I'm a bit confused about how this knows how to connect to a plex server. I see there's some documentation about configuration, but it's not entirely clear to me whether it's a configuration file, envvars or some kind of interactive panel with state in a file.

If there's a configuration file available, I think it would be essential to have a `settings` option. And if it's saving state from a web panel to files, I'm a little bit unsure about both setting the working directory into the package, and bindmounting `var/lib/overseerr` into the package.

Have you dogfooded this module?
