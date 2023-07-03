From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 00:44:34 +0000
Message-ID: <237651.rc1249954235@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1249662720@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1249662720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1249954235
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/wrapper.sh b/pkgs/tools/games/slipstream/wrapper.sh
> @@ -0,0 +1,11 @@
> [...]
> +
> +mkdir -p "$_base"
> +mkdir "$_base/mods" # FIX: slipstream needs mods dir to exist
> +mkdir "$_base/backup"
> +
> +cd "$_base"
> +
> +java -jar "$jar_file"

It's the only way I was able to get it to work; Slipstream checks if a few directories exist in the directory it's run (namely the mods directory). They can't be in the nix store since they wouldn't be writable to add mods.

I'd be 100% okay with changing the paths or doing something else; I was just trying to get it to work and judging by people debugging Slipstream online this is what I deemed best. :)
