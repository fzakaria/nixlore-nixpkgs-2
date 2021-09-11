From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 13:45:14 +0000
Message-ID: <136233.rc706615104@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706453932@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706453932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706615104
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,101 @@
> [...]
> +    systemd.services.owncast = {
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = baseNameOf cfg.dataDir;

Looks like you might have been better off with the `preStart` after all... Sorry about that. Take a look at [this](https://github.com/NixOS/nixpkgs/commit/2e3220d65faaaa236a6ca1916f9ba95d6467fa80#diff-9d39641ee77d01c796971694d01fa548860751b9055db1890f3a680a59f06fe4R13-R15) and [this](https://github.com/NixOS/nixpkgs/commit/2e3220d65faaaa236a6ca1916f9ba95d6467fa80#diff-9d39641ee77d01c796971694d01fa548860751b9055db1890f3a680a59f06fe4R72-R83).
