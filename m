From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 09:10:53 +0000
Message-ID: <136233.rc706587271@nixpkgs.nixlore.dev>
In-Reply-To: <136233.rc706455770@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.rc706455770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r706587271
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/owncast.nix b/nixos/modules/services/misc/owncast.nix
> @@ -0,0 +1,101 @@
> [...]
> +      type = types.str;
> +      default = "owncast";
> +      description = "Group under which owncast runs.";
> +    };
> +
> +    listen = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

I would guess, it makes sense to use a default value that works stand alone 🤔
That makes it easier for people to try out.
"-webserver-ip" is a optional value. It defaults to 0.0.0.0. I wanted to include the option to use it with a reverse proxy.

But you are right: most "production setups" will use a reverse proxy -> 127.0.0.1.
What do you think? Should we change the default setting to localhost?

In that case: we should change the openFirewall behaviour as well: the rtmp port still needs to be reachable.
