From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: Set a writable lockdir
Date: Wed, 29 Sep 2021 03:57:05 +0000
Message-ID: <138548.rc718133332@nixpkgs.nixlore.dev>
In-Reply-To: <138548.patch.e66332826a5b@nixpkgs.nixlore.dev>
References: <138548@nixpkgs.nixlore.dev> <138548.patch.e66332826a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138548#discussion_r718133332
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>      "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
>      "--enable-uinput" # explicit activation because build env has no uinput
>      "--enable-devinput" # explicit activation because build env has no /dev/input
> +    "--with-lockdir=/run/lirc/lock" # /run/lock is not writable for 'lirc' user

The lock dir is a decision of the operating system configuration, so please move this line to NixOS systemd.servcies.lircd.ExecStart
