From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 23 Dec 2020 20:51:24 +0000
Message-ID: <97553.rc548227089@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548227089
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,236 @@
> [...]
> +      description = "mpdscribble mpd scrobble client";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mpdscribble";
> +        RuntimeDirectory = "mpdscribble";
> +        RuntimeDirectoryMode = "700";
> +        ExecStartPre = preStart;

This implies that the `passwordFile` options are no more secure than the `password` options you have. If a `DynamicUser` can read the file provided by the `passwordFile` option then **any** user can read this file.

You likely want to either want to use:
- [`systemd` credentials logic](https://github.com/systemd/systemd/blob/6706384a89ae0c462e7172588c80667190c4d9e2/NEWS#L320)
- some advice from [this](https://cedwards.xyz/protecting-systemd-service-secrets/) blog, or
- [prefix `ExecStartPre` with a `+`](https://www.freedesktop.org/software/systemd/man/systemd.service.html)
