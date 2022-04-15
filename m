From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Properly shut down the system
Date: Fri, 15 Apr 2022 14:59:27 +0000
Message-ID: <168774.c1100159647@nixpkgs.nixlore.dev>
In-Reply-To: <168774@nixpkgs.nixlore.dev>
References: <168774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168774#issuecomment-1100159647
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [systemd docs](https://systemd.io/INITRD_INTERFACE/):

> If the executable /run/initramfs/shutdown exists systemd will use it to jump back into the initrd on shutdown. /run/initramfs/ should be a usable initrd environment to which systemd will pivot back and the shutdown executable in it should be able to detach all complex storage that for example was needed to mount the root file system. It’s the job of the initrd to set up this directory and executable in the right way so that this works correctly. The shutdown binary is invoked with the shutdown verb as argv[1], optionally followed (in argv[2], argv[3], … systemd’s original command line options, for example --log-level= and similar.
