From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: Allow to configure a credentialsFile
Date: Thu, 10 Sep 2020 13:46:59 +0000
Message-ID: <95599.rc486353602@nixpkgs.nixlore.dev>
In-Reply-To: <95599.rc486326659@nixpkgs.nixlore.dev>
References: <95599@nixpkgs.nixlore.dev> <95599.rc486326659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95599#discussion_r486353602
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -181,7 +193,12 @@ in {
>  
>        serviceConfig = {
>          User = "${cfg.user}";
> -        ExecStart = "${pkgs.mpd}/bin/mpd --no-daemon ${mpdConf}";
> +        ExecStart = "${pkgs.mpd}/bin/mpd --no-daemon /etc/mpd.conf";
> +        ExecStartPre = pkgs.writeScript "mpd-start-pre" ''

What would be the benefit? The only notable difference I see is the permissions of this file, previously it was `r--r--r--` and now it's `rw-r-----`.
