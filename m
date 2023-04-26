From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 21:33:06 +0000
Message-ID: <202935.rc1178420138@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178275528@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178275528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178420138
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/wrapper.nix b/pkgs/applications/office/activitywatch/wrapper.nix
> @@ -0,0 +1,18 @@
> [...]
> +symlinkJoin {
> +  name = "activitywatch-${aw-server-rust.version}";
> +  paths = [
> +    aw-server-rust.out
> +    aw-qt.out
> +    aw-watcher-afk.out
> +    aw-watcher-window.out
> +  ] ++ (lib.forEach extraWatchers (p: p.out));

I originally added the symlink join for convenience sake, as the program requires all of these individual parts to function (ie just installing `aw-qt` is useless) and upstream distributes them together. However, I'm not sure if this is standard practice or the correct way to do it, and if not I'm fine with removing it.
