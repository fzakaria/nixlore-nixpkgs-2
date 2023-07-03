From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Mon, 03 Jul 2023 17:29:52 +0000
Message-ID: <237651.rc1251142902@nixpkgs.nixlore.dev>
In-Reply-To: <237651.rc1249662720@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.rc1249662720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1251142902
X-GitHub-Login: gaelreyrol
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

It seems Slipstream is indeed working like this. Maybe you could add a comment to explain / point a line in the source code? Looks like it is around here: https://github.com/Vhati/Slipstream-Mod-Manager/blob/master/src/main/java/net/vhati/modmanager/cli/SlipstreamCLI.java#L105
