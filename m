From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Tue, 31 Jan 2023 00:39:56 +0000
Message-ID: <210307.rc1091308660@nixpkgs.nixlore.dev>
In-Reply-To: <210307.rc1091305178@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.rc1091305178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1091308660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-bin.nix b/nixos/modules/services/misc/stash-bin.nix
> @@ -0,0 +1,117 @@
> [...]
> +          rm -f ~/.stash/ffmpeg && ln -s ${cfg.ffmpegPkg}/bin/ffmpeg ~/.stash/ffmpeg;
> +          rm -f ~/.stash/ffprobe && ln -s ${cfg.ffmpegPkg}/bin/ffprobe ~/.stash/ffprobe;
> +        '';
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          Restart = "on-failure";
> +          DynamicUser = true;

That recommendation seems to contradict the option removal, which I agree with.
