From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: device files for Brother DS-620 scanner owned by group "disk" despite udev rules
Date: Thu, 01 Oct 2020 21:28:37 +0000
Message-ID: <99221.c702408038@nixpkgs.nixlore.dev>
In-Reply-To: <99221@nixpkgs.nixlore.dev>
References: <99221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99221#issuecomment-702408038
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I compare a working versus failing process hierarchy, I get:

    systemd(1)───systemd(8343)─┬─.simple-scan-wrapped(20023)
                               └─.gnome-shell-wrapped(8540)───.simple-scan-wrapped(20462)
                                 ^~~~~~~~~~~~~~~~~~~~~~~~~
                                 LD_LIBRARY_PATH isn't set

So the only difference is that launching from the Gnome shell places `gnome-shell` in the hierarchy, while launching from a shortcut does not... and the `gnome-shell` process doesn't have `LD_LIBRARY_PATH` in its environment, which prevents it from being inherited by the latter `simple-scan` process
