From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Sun, 25 Apr 2021 11:19:37 +0000
Message-ID: <120526.rc619798608@nixpkgs.nixlore.dev>
In-Reply-To: <120526.rc619770151@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev> <120526.rc619770151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#discussion_r619798608
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -251,16 +251,54 @@ in {
>          User = "hass";
>          Group = "hass";
>          Restart = "on-failure";
> +        KillSignal = "SIGINT";
> +
> +        # Hardening
> +        AmbientCapabilities = lib.mkForce [

Yeah, could be. The `lib.mkForce` is a Copy/paste remainder of my local test setup.
