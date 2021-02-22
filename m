From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Mon, 22 Feb 2021 19:32:49 +0000
Message-ID: <110473.c783618918@nixpkgs.nixlore.dev>
In-Reply-To: <110473@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#issuecomment-783618918
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally, on a NixOS host, how does the toolbox(1) binary work? Is /nix/store/hash-unique-to-version-toolbox) bind mounted as /usr/bin/toolbox? What about glibc's shared object?

There is a symlink ~/.nix-profile that points to your current active profile, which is similar to a system image after a transactional update in silverblue. This is located somewhere in `/nix/var` like `/nix/var/nix/profiles/per-user/michael/profile/bin` which contains links to all installed binaries in the current profile, wuch as `/nix/store/hash-unique-to-version-toolbox`. In practice, the nix-installer puts `~/.nix-profile/bin` on your PATH, and when you launch toolbox launches, it's redirected transparently to the nix store location.

For reference, when toolbox is installed on my system:

```bash
❯ ls -alt ~/.nix-profile/bin/toolbox
lrwxrwxrwx 2 root root 70 Dec 31  1969 /home/mjlbach/.nix-profile/bin/toolbox -> /nix/store/dv0vwwx108sq52d9q7qanpzbbl2vjfnl-toolbox-0.0.99/bin/toolbox
```
And the binds into the toolbox container. Note the hashes will change on every upgrade of glibc or toolbox (or if any of their input dependencies change due to the design of nix addressing derivations by their inputs rather than outputs) leading to a dead link into the container, which is the last remaining problem I'm mulling over.

```
        "HostConfig": {
            "Binds": [
                "devpts:/dev/pts",
                "/nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25:/nix/store/m0xa5bz7vw7p43wi0jppvvi3c9vgqvp7-glibc-2.32-25:ro,rprivate,rbind",
                "/dev:/dev:rslave,rw,nosuid,rbind",
                "/var:/run/host/var:rslave,rw,rbind",
                "/run/user/1000:/run/user/1000:rw,rprivate,nosuid,nodev,rbind",
                "/run:/run/host/run:rslave,rw,nosuid,nodev,rbind",
                "/boot:/run/host/boot:rslave,rw,rbind",
                "/tmp:/run/host/tmp:rslave,rw,rbind",
                "/run/dbus/system_bus_socket:/run/dbus/system_bus_socket:rw,rprivate,nosuid,nodev,rbind",
                "/etc:/run/host/etc:rw,rprivate,rbind",
                "/home/mjlbach:/home/mjlbach:rslave,rw,rbind",
                "/usr:/run/host/usr:rw,rslave,rbind",
                "/nix/store/dv0vwwx108sq52d9q7qanpzbbl2vjfnl-toolbox-0.0.99/share/profile.d/toolbox.sh:/etc/profile.d/toolbox.sh:ro,rprivate,rbind",
                "/nix/store/dv0vwwx108sq52d9q7qanpzbbl2vjfnl-toolbox-0.0.99/bin/toolbox:/usr/bin/toolbox:ro,rprivate,rbind",
                "/mnt:/mnt:rslave,rw,rbind"
            ],
```

> Normally, on a NixOS host, how does the toolbox(1) binary work? Is /nix/store/hash-unique-to-version-toolbox) bind mounted as /usr/bin/toolbox? What about glibc's shared object? What do you mean by the toolbox binary is handled automatically?

Yes, `/nix/store/hash-unique-to-version-toolbox` is mounted as `/usr/bin/toolbox` and `/nix/store/hash-unique-to-version-glibc` is mounted as `/nix/store/hash-unique-to-version-glibc` due to my patch. This is done, because toolbox has the store path to glibc hardcoded into the binary. When you run `podman inspect` on the container image, you can see the store paths for both of these.

> Barring details, I think I agree with the overall direction of that PR. I am busy with some non-Toolbox things right now. I will get to it as soon as I can switch back.

Terrific, and I'm happy to help out as much as possible. Getting toolbox support for nixos will be a huge boon for nixos users.

> I should probably set up a NixOS VM to play with.

NixOS is very fun to play around with, and it's very cool to see how silverblue/nix/guix are all tackling packaging problems :)
