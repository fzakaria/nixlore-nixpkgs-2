From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Tue, 31 Jan 2023 00:50:14 +0000
Message-ID: <210307.rc1091313790@nixpkgs.nixlore.dev>
In-Reply-To: <210307.rc1091305178@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.rc1091305178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1091313790
X-GitHub-Login: lovesegfault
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

Getting rid of `user` seems okay, but a way to at least set `SupplementaryGroups` would be good, since this will be accessing files on disk and the perms will matter.
