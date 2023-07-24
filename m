From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange nondeterministic boot failure when `boot.initrd.systemd.enable=true`
Date: Mon, 24 Jul 2023 02:47:36 +0000
Message-ID: <245089.c1647117621@nixpkgs.nixlore.dev>
In-Reply-To: <245089@nixpkgs.nixlore.dev>
References: <245089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245089#issuecomment-1647117621
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I personally use boot.initrd.systemd.emergencyAccess = config.user.users.root.hashedPassword; but this assumes you're using hashedPassword on your regular root account.

I will try this, thanks!

@ElvishJerricco Regarding your diagnosis, did you check the full log which I had appended at the bottom of the initial description of this issue?

The events you mentioned seem to be happening like you expect they should:

```
023-07-23T20:15:03.277858+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: /sysroot should be mounted in the initrd, will request daemon-reload.
2023-07-23T20:15:03.277862+00:00 wizylap daemon.info systemd[1]: Reloading requested from client PID 680 (unit initrd-parse-etc.service)...
2023-07-23T20:15:03.277865+00:00 wizylap daemon.info systemd[1]: Reloading...
2023-07-23T20:15:03.277869+00:00 wizylap daemon.info systemd[1]: Reloading finished in 128 ms.
2023-07-23T20:15:03.277874+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: Requesting initrd-fs.target/start/replace...
2023-07-23T20:15:03.277879+00:00 wizylap daemon.info systemd-sysroot-fstab-check[680]: Requesting swap.target/start/replace...
2023-07-23T20:15:03.277884+00:00 wizylap daemon.info systemd[1]: initrd-parse-etc.service: Deactivated successfully.
```

Here we just saw `systemd-sysroot-fstab-check` / `initrd-parse-etc.service` running.
Immediately afterwards:

```
2023-07-23T20:15:03.277888+00:00 wizylap daemon.info systemd[1]: Finished Mountpoints Configured in the Real Root.
2023-07-23T20:15:03.277891+00:00 wizylap daemon.info systemd[1]: Reached target Initrd File Systems.
2023-07-23T20:15:03.277895+00:00 wizylap daemon.info systemd[1]: Starting NixOS Activation...
2023-07-23T20:15:03.277900+00:00 wizylap daemon.info initrd-nixos-activation-start[690]: booting system configuration /nix/store/6gzh1m84v0y05ckp5yjmq4xdcliwph4x-nixos-system
-wizylap-23.05.git.c5683679fda4
2023-07-23T20:15:03.277905+00:00 wizylap daemon.info initrd-nixos-activation-start[690]: running activation script...
2023-07-23T20:15:03.277909+00:00 wizylap daemon.info initrd-nixos-activation-start[721]: setting up /etc...
2023-07-23T20:15:03.277914+00:00 wizylap daemon.info systemd[1]: initrd-nixos-activation.service: Deactivated successfully.
2023-07-23T20:15:03.277918+00:00 wizylap daemon.info systemd[1]: Finished NixOS Activation.
```

Here we saw `initrd-nixos-activation` script / service running. Immediately afterwards:

```
2023-07-23T20:15:03.277921+00:00 wizylap daemon.info systemd[1]: Reached target Initrd Default Target.
2023-07-23T20:15:03.277926+00:00 wizylap daemon.info systemd[1]: Starting Cleaning Up and Shutting Down Daemons...
```

Here we saw `initrd.target` being reached and only afterwards did we see `initrd-cleanup.service` starting.

So as far as I can tell there is nothing wrong with any of the issues you mentioned?

I have noticed that after all this has happened, `/sysroot` gets unmounted, then `initrd-switch-root.service` tries to start but fails because the `os-release` file is missing inside `/sysroot`.

I have also noticed that in those boots where I don't experience this issue, `/sysroot` does not get unmounted before `initrd-switch-root.service` starts.

But the other mountpoints such as `/sysroot/{dev,run,...}` always do get unmounted just before `initrd-switch-root.service` starts, whether I experience this issue or not.

I don't know what is causing `/sysroot` to get unmounted, though. I have enabled the `rd.systemd.log_level=debug`  kernel parameter so when I experience this issue again, I will provide more verbose logs.
