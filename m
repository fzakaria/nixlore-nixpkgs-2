From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Thu, 09 Sep 2021 12:00:31 +0000
Message-ID: <136233.rc705260452@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc703900267@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc703900267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r705260452
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    systemd.services.owncast = {
> +      wantedBy = [ "network.target" ];
> +      preStart = ''

@aanderse With the help of @pinpox, I was able to replace the `preStart` block through `systemd.tmpfiles.rules`.
