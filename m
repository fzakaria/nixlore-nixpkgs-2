From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 15:35:29 +0000
Message-ID: <94055.rc801766129@nixpkgs.nixlore.dev>
In-Reply-To: <94055.rc801746743@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.rc801746743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801766129
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
> @@ -1,52 +1,82 @@
> [...]
> -  configureFlags = [
> -    (if enableSystemd then "--enable-systemd" else "--disable-systemd")
> -    "--disable-dummy"
> -    "--disable-cron"
> -    "--enable-introspection"
> -    "--disable-offline-update"
> -    "--localstatedir=/var"
> -    "--sysconfdir=/etc"

should it use configs from /etc? Where should the state be stored?

I can't figure out how it does installs, does it manage the user profile via nix-env?
