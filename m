From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: convert netatalk to settings-style configuration
Date: Tue, 18 May 2021 02:24:34 +0000
Message-ID: <123164.rc633985570@nixpkgs.nixlore.dev>
In-Reply-To: <123164.patch.5900fdccc707@nixpkgs.nixlore.dev>
References: <123164@nixpkgs.nixlore.dev> <123164.patch.5900fdccc707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123164#discussion_r633985570
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/netatalk.nix b/nixos/modules/services/network-filesystems/netatalk.nix
> @@ -135,10 +80,11 @@ in
>          Type = "forking";
>          GuessMainPID = "no";
>          PIDFile = "/run/lock/netatalk";
> -        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -m 0755 -p /var/lib/netatalk/CNID";
> -        ExecStart  = "${pkgs.netatalk}/sbin/netatalk -F ${afpConfFile}";
> +        ExecStartPre =
> +          "${pkgs.coreutils}/bin/mkdir -m 0755 -p /var/lib/netatalk/CNID";

Not related to this PR, but is there any reason we couldn't replace this with `StateDirectory`? If so... any motivation to do that in this PR? Or some other time.
