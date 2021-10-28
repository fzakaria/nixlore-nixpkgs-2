From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Thu, 28 Oct 2021 16:30:28 +0000
Message-ID: <123917.rc738563464@nixpkgs.nixlore.dev>
In-Reply-To: <123917.rc737839130@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev> <123917.rc737839130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#discussion_r738563464
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -8,13 +8,21 @@
> [...]
>  , systemd
>  , fetchpatch
>  }:
>  
> +let
> +  # Mosquitto needs external poll enabled in libwebsockets.
> +  # Upstream does not recommend enabling it, so we'll only enable it here,
> +  # rather than enabling it for all users of libwebsockets.

I guess it might be useful for someone in some case, so let's go for it.
