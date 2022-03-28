From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Mon, 28 Mar 2022 10:48:33 +0000
Message-ID: <165453.rc836295656@nixpkgs.nixlore.dev>
In-Reply-To: <165453.patch.a3e0698bf6fd@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.patch.a3e0698bf6fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r836295656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -78,12 +73,10 @@ in
> [...]
> -        default = "systemd";
> +        default = "/run/current-system/systemd/lib/systemd/systemd";
>          type = types.str;
>          description = ''
> -          The program to execute to start systemd. Typically
> -          <literal>systemd</literal>, which will find systemd in the
> -          PATH.
> +          The program to execute to start systemd.

Why does this stay configurable, but now defaults to `/run/current-system/systemd/lib/systemd/`?

This smells a bit like we have some semi-static interface / assumptions now here? The default (and why) should probably be documented in the description.
