From: "Xiami2012" <Xiami2012@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/zookeeper: Take the same JRE we build zookeeper with by default
Date: Tue, 26 Apr 2022 10:17:55 +0000
Message-ID: <169310.rc858540866@nixpkgs.nixlore.dev>
In-Reply-To: <169310.rc857714975@nixpkgs.nixlore.dev>
References: <169310@nixpkgs.nixlore.dev> <169310.rc857714975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169310#discussion_r858540866
X-GitHub-Login: Xiami2012
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -518,6 +518,10 @@ In addition to numerous new and upgraded packages, this release has the followin
>    you should change the package you refer to. If you don't need them update your
>    commands from `otelcontribcol` to `otelcorecol` and enjoy a 7x smaller binary.
>  
> +- `services.zookeeper` has a new option `jre` for specifying the JRE to start
> +  zookeeper with. It defaults to the JRE built with `pkgs.zookeeper` instead of
> +  `pkgs.jre`.

Thanks!

And I'm also curious on why not just set `ExecStart=${pkgs.zookeeper}/bin/zkServer.sh start-foreground` or simply wrap around `zkServer.sh` 😃
