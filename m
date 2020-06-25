From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Thu, 25 Jun 2020 17:52:02 +0000
Message-ID: <91403.rc445734914@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r445734914
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

> Then it should IMHO go to /usr/local/lib/systemd/system – “System units installed by the administrator” resp. $(PREFIX)/lib/systemd/system since administrator does not create them.

Yeah, I fully agree with that, but there's one problem: If I make changes to these files and they get installed to `/usr/local/*`, the old configs in `/etc/*` will still override all of the newer files. It's basically a breaking change, as users have to make sure they delete the old files manually.
