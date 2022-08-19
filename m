From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 00:11:17 +0000
Message-ID: <181171.rc949695293@nixpkgs.nixlore.dev>
In-Reply-To: <181171@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949695293
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
> @@ -28,7 +28,7 @@ mkDerivation {
>      for i in src/SysUtil.cpp src/FileSizeStatsWindow.cpp
>      do
>        substituteInPlace $i \
> -        --replace /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open
> +        --replace /usr/bin/xdg-open xdg-open

Is it possible to use makeWrapper here? This will break opening links for anyone who doesn't have `xdg-utils` explicitly installed.

Also, I made sure to verify the source code. It looks like it's being passed to `QProcess::startDetached` which thankfully supports reading from `$PATH` when not given a full path.

https://github.com/shundhammer/qdirstat/blob/1.8/src/FileSizeStatsWindow.cpp#L499
