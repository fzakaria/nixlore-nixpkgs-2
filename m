From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Sat, 27 Jun 2020 21:41:13 +0000
Message-ID: <91403.rc446570068@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r446570068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

> I think it might be confusing if make uninstall removes files that might have not necessarily been installed by xow (maybe the system administrator modified them).

Yes, that is why there is a distinction between `/etc` and the rest of the file system. And also why users are discouraged from running `make install` and instead are supposed to create packages for software they want to use. (At least that was the case on Arch when I used it, and NixOS does not even allow installing stuff to `/usr`.)

But with 0.5 the seals were broken and we can no longer be sure who is the owner of files in `/etc` (unless we decide to rename the files to something like `xow-6`). (Or hope not many people installed 0.5 yet and that those who did will read the release notes or the pinned issue.)

> Do you think moving the xow executable from /usr/local/bin to /usr/local/libexec might also be preferable?

Yeah, moving it to `libexecdir` is a good idea. It is what most freedesktop/gnome daemons do and it also matches the docs https://www.gnu.org/prep/standards/html_node/Directory-Variables.html#index-libexecdir
