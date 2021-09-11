From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 09:16:44 +0000
Message-ID: <136233.rc706587794@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706453932@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706453932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706587794
X-GitHub-Login: MayNiklas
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

I'm not really sure how to deal with that.
You are correct: StateDirectory limits cfg.dataDir to /var/lib/...
To my understanding, it makes sense to use StateDirectory in this case.
How about changing the documentation of `cfg.dataDir`?
