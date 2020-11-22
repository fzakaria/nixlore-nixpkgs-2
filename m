From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: add wrapper for systemd
Date: Sun, 22 Nov 2020 10:41:42 +0000
Message-ID: <104545.c731728227@nixpkgs.nixlore.dev>
In-Reply-To: <104545@nixpkgs.nixlore.dev>
References: <104545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104545#issuecomment-731728227
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `/run/current-system/systemd/bin`
> 
> How does that work on non-nixos?

I meant to wrap the binary to add this path to `$PATH`. Other distros probably already have their running `systemctl` in `$PATH`.

But first, what is your PR trying to fix? Looking back at `libcontainer/cgroups/systemd/user.go`, shelling out to `systemctl` is a "last resort" mechanism, if `DBUS_SESSION_BUS_ADDRESS` and `${XDG_RUNTIME_DIR}/bus` both can't be found.
