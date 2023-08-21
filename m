From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/modules: Add timetagger service
Date: Mon, 21 Aug 2023 21:14:32 +0000
Message-ID: <250356.rc1300653402@nixpkgs.nixlore.dev>
In-Reply-To: <250356.patch.51677234de6d@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev> <250356.patch.51677234de6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356#discussion_r1300653402
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/timetagger/default.nix b/pkgs/servers/timetagger/default.nix
> @@ -24,8 +24,6 @@ python3.pkgs.buildPythonApplication {
>      echo "#!${python3.interpreter}" >> $out/bin/timetagger
>      cat timetagger/__main__.py >> $out/bin/timetagger
>      chmod +x $out/bin/timetagger
> -    wrapProgram $out/bin/timetagger \
> -      --set TIMETAGGER_BIND "${addr}:${toString port}"

This is a breaking change and I do not think it is a good idea.

If you really want to do this, at least also remove the `, addr ? "127.0.0.1"` `, port ? 8082` at the top of this file.
