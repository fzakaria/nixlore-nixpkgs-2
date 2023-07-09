From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Sun, 09 Jul 2023 20:48:48 +0000
Message-ID: <233031.rc1257540016@nixpkgs.nixlore.dev>
In-Reply-To: <233031.rc1201855191@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev> <233031.rc1201855191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#discussion_r1257540016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/hardcode-paths.patch b/pkgs/applications/misc/nut/hardcode-paths.patch
> @@ -1,13 +1,15 @@
> [...]
>  +	"@neon@",
> ++	"@libmodbus@",
> ++	"@netsnmp@",
> + 	/* Use the library path (and bitness) provided during ./configure first */
>   	LIBDIR,
> - 	"/usr/lib64",
> - 	"/lib64",
> + 	"/usr"LIBDIR,

that's a change done by upstream https://github.com/networkupstools/nut/blob/master/common/common.c#L1809-L1811

We can probably ignore that
