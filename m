From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: fix typo in udev rule syntax
Date: Tue, 24 Nov 2020 07:52:41 +0000
Message-ID: <104734.rc529266505@nixpkgs.nixlore.dev>
In-Reply-To: <104734.rc529189614@nixpkgs.nixlore.dev>
References: <104734@nixpkgs.nixlore.dev> <104734.rc529189614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104734#discussion_r529266505
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1246,7 +1246,7 @@ in
>              '';
>  
>              # Udev attributes for systemd to name the device and to create a .device target.
> -            systemdAttrs = n: ''NAME:="${n}", ENV{INTERFACE}:="${n}", ENV{SYSTEMD_ALIAS}:="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';
> +            systemdAttrs = n: ''NAME:="${n}", ENV{INTERFACE}="${n}", ENV{SYSTEMD_ALIAS}="/sys/subsystem/net/devices/${n}", TAG+="systemd"'';

Yes, only the `ENV` assignments need fixing. Unless I'm missing something in [udev's manual](https://www.freedesktop.org/software/systemd/man/udev.html) it looks like `ENV{FOO}:=` could be valid, but it is not.
I tried to search for `"ENV key takes" udev`, to no avail.
I searched examples, they all use `ENV{FOO}=`, not `ENV{FOO}:=`, eg. https://github.com/M0Rf30/android-udev-rules/blob/master/51-android.rules
