From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Thu, 01 Oct 2020 12:35:24 +0000
Message-ID: <99221.c702103947@nixpkgs.nixlore.dev>
In-Reply-To: <99221@nixpkgs.nixlore.dev>
References: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702103947
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing useful in `simple-scan --debug`

My scanner device appears as:

    $ ls -l /dev/sg0                                                                                             
    crw-rw-rw-+ 1 root disk 21, 0 Oct  1 13:08 /dev/sg0

I am not a member of the `disk` group:

    $ id                                                                                                                 
    uid=1000(dan) gid=100(users) groups=100(users),1(wheel),17(audio),26(video),57(networkmanager),59(scanner),62(systemd-journal),131(docker)

Diffing the `env` for each terminal finds that when launched from a keyboard shortcut, the working environments have:

    LD_LIBRARY_PATH=/nix/store/...-sane-config/lib/sane

And indeed, injecting that into a broken terminal and launching simple-scan from in there works correctly.

So now I guess the question is where that `LD_LIBRARY_PATH` value is coming from, and why it's not present in applications launched normally from gnome-shell.
