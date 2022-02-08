From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 08 Feb 2022 15:37:46 +0000
Message-ID: <94055.rc801768691@nixpkgs.nixlore.dev>
In-Reply-To: <94055.rc801746743@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev> <94055.rc801746743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#discussion_r801768691
X-GitHub-Login: jtojnar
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

State should go to `localstatedir` (which suffers from the same issue as `sysconfdir`). Though I would expect it to be mostly stateless (maybe there are some caches).
