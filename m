From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Sat, 27 Jun 2020 21:24:45 +0000
Message-ID: <91403.rc446568779@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r446568779
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

I think it might be confusing if `make uninstall` removes files that might have not necessarily been installed by xow (maybe the system administrator modified them). Adding an additional target like `purge` would be a good option I think.

@jtojnar Do you think moving the xow executable from `/usr/local/bin` to `/usr/local/libexec` might also be preferable? The recommended way to launch xow is via the systemd service and running xow manually (in addition to the service) usually causes problems.
