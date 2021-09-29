From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: Set a writable lockdir
Date: Wed, 29 Sep 2021 13:01:44 +0000
Message-ID: <138548.rc718487861@nixpkgs.nixlore.dev>
In-Reply-To: <138548.rc718133332@nixpkgs.nixlore.dev>
References: <138548@nixpkgs.nixlore.dev> <138548.rc718133332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138548#discussion_r718487861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>      "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
>      "--enable-uinput" # explicit activation because build env has no uinput
>      "--enable-devinput" # explicit activation because build env has no /dev/input
> +    "--with-lockdir=/run/lirc/lock" # /run/lock is not writable for 'lirc' user

``/var/run`` should be a symlink to ``/run``. If someone really needs to change this we can make this overridable in the future.
