From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Mon, 06 Dec 2021 12:50:30 +0000
Message-ID: <148541.rc762978065@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762430559@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762430559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762978065
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    users = {
> +      users.asf = {
> +        home = cfg.dataDir;
> +        createHome = true;

`systemd` is **very** declarative - `StateDirectory` is very declarative! You shouldn't hate it! From observations I have noticed that **many** of the problems that come up, when using anything other than `StateDirectory` (ie. `createHome` or `systemd.tmpfiles`), are because we're **forcing** a declarative answer on the sysadmins stateful solution. Network attached storage cannot be made stateless (well... not easily at least, and not in a single module :wink:) so we need to resist trying to make everything fit our paradigm. Give the sysadmin an escape hatch.

I hope this makes you hate the solution less.
