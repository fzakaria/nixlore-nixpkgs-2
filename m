From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Mon, 07 Nov 2022 18:05:43 +0000
Message-ID: <199705.rc1015742231@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1015660414@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1015660414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1015742231
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -555,31 +562,35 @@ in {
> [...]
> +        lp.gid = ids.gids.lp;
> +        cdrom.gid = ids.gids.cdrom;
> +        tape.gid = ids.gids.tape;
> +        audio.gid = ids.gids.audio;
> +        video.gid = ids.gids.video;
> +        dialout.gid = ids.gids.dialout;
> +        nogroup.gid = ids.gids.nogroup;
> +        users.gid = ids.gids.users;

I think we should keep creating it, at least for a while. One release cycle? I can imagine it makes migration a bit easier -- think multi-machine setups, shared filesystems etc.?
