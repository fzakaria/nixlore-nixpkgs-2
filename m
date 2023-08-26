From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sat, 26 Aug 2023 13:48:23 +0000
Message-ID: <250396.rc1306440595@nixpkgs.nixlore.dev>
In-Reply-To: <250396.rc1306439723@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev> <250396.rc1306439723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#discussion_r1306440595
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -62,6 +62,8 @@ mkYarnPackage {
>    buildPhase = ''
>      # Yarn writes cache directories etc to $HOME.
>      export HOME=$PWD/yarn_home
> +    substituteInPlace package.json \

I guess this patch function would have to go into `update.py`
