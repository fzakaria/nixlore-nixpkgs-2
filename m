From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Switch to ManagerEnvironment=
Date: Mon, 28 Mar 2022 12:38:53 +0000
Message-ID: <165453.rc836383079@nixpkgs.nixlore.dev>
In-Reply-To: <165453.rc836295656@nixpkgs.nixlore.dev>
References: <165453@nixpkgs.nixlore.dev> <165453.rc836295656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165453#discussion_r836383079
X-GitHub-Login: dasJ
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

You can ask @grahamc about that: #93110. It won't work with the new systemd stage 1 anymore anyway because we need to transition to systemd directly
