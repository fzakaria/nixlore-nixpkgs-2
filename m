From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hw-probe: init at 1.6.4
Date: Sun, 17 Apr 2022 02:01:48 +0000
Message-ID: <168787.rc851691329@nixpkgs.nixlore.dev>
In-Reply-To: <168787.rc851566204@nixpkgs.nixlore.dev>
References: <168787@nixpkgs.nixlore.dev> <168787.rc851566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168787#discussion_r851691329
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hw-probe/default.nix b/pkgs/tools/system/hw-probe/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        pciutils
> +        usbutils
> +        edid-decode
> +      ];
> +      recommendedPrograms = [
> +        mcelog
> +        hdparm
> +        systemd # (systemd-analyze)

Thanks @linuxhw - seeing you helpfully drop by motivates me to try and get the PR accepted.

> I don't think it's a good idea to require installation of systemd.
>
> The tool should probe for systemd-analyze only if systemd is already installed and used by the computer owner.

Fair enough, I should probably add a `systemdSupport` input argument to support non-NixOS use cases.

(Note that nix has a slightly different interpretation of "installation" which means something more like "make binaries available in a specific context", rather than what I would call "activation". Never-the-less your point is well taken.)

---
Quick suggestion that may require a separate PR to make the change treewide:

How do others feel about a nixpkgs config flag for `config.systemdSupport` so that the input argument can be implemented as `systemdSupport ? config.systemdSupport or stdenv.isLinux`?

I.e. `config.systemdSupport` would be similar to [other nixpkgs config flags](https://github.com/NixOS/nixpkgs/issues/116141#issuecomment-798783043) like `config.cudaSupport`.

I've noticed that some other packages have input flags like `systemdSupport ? stdenv.isLinux` or `systemdSupport ? stdenv.hostPlatform.isLinux`. However I've personally worked with nix + non-systemd linux, so I find that default to be a little off target.
