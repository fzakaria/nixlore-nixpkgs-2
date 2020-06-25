From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Thu, 25 Jun 2020 00:55:16 +0000
Message-ID: <91403.rc445249867@nixpkgs.nixlore.dev>
In-Reply-To: <91403.patch.6b529db3295b@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.patch.6b529db3295b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r445249867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

Looks like all these paths changed:

https://github.com/medusalix/xow/commit/29999d577a1a775a028ae9981c5cc37d86e7cec1

Not sure if it is correct, though. See for example https://unix.stackexchange.com/questions/333697/etc-udev-rules-d-vs-lib-udev-rules-d-which-to-use-and-why

**Edit:** Yeah, my suspicion was right – the previous values were correct. Reading `systemd.unit (5)`, the path `/etc/systemd/system` is described as “System units created by the administrator”, whereas the previous value `/lib/systemd/system` had “System units installed by the distribution package manager”.

**Edit 2:** And also https://unix.stackexchange.com/questions/206315/whats-the-difference-between-usr-lib-systemd-system-and-etc-systemd-system. `/etc` is reserved for sysadmins, packages should install to `/lib`.
