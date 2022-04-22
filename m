From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: config is seemingly garbage-collected
Date: Fri, 22 Apr 2022 08:39:29 +0000
Message-ID: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Today, pas midnight (00:00) my nextcloud instance broke. It was giving the following error:
```
Internal Server Error

The server encountered an internal error and was unable to complete your request.
Please contact the server administrator if this error reappears multiple times, please include the technical details below in your report.
More details can be found in the webserver log.
<br />
<b>Fatal error</b>:  Uncaught TypeError: flock(): Argument #1 ($stream) must be of type resource, bool given in /nix/store/y6hqghw0ax0ybxdiaalbn1zk3s4qk5bz-nextcloud-23.0.3/lib/private/Config.php:215
```
In the corresponding php file, it seems like the actual config file is unreadable or doesn't exist.

I tried restarting `nginx` and `php-fpm-nextcloud`, but the error persisted.

Looking at the log file, a few moments before these error messages occurred, an automatic `nix-gc` happened, containing among the listing of deleted files the following log line:
```
Apr 22 00:00:02 space nix-gc-start[1148255]: deleting '/nix/store/hrz874jjb96mrwxf2n4sycqfswfci6a0-nextcloud-config.php'
```
**The crash was fixed by rebuilding the system.** This seems to suggest that the config was actually still being referenced somewhere, as restarting the relevant services wasn't doing anything.

I _think_ it could be caused by the following line:

https://github.com/NixOS/nixpkgs/blob/821a81dcc4e872bf2836ac18b12938e7de6c0f49/nixos/modules/services/web-apps/nextcloud.nix#L776

Where the `overrideConfig` is garbage collected. But that seems weird, because the current config should reference this file somehow.

### Steps To Reproduce

Unfortunately I could not reproduce this by performing a `nix-collect-garbage -d` manually. By rebuilding and garbage collecting my system, I think I also removed all evidence required to troubleshoot this issue unfortunately.

### Expected behavior

Nextcloud shouldn't stop working after a garbage collect.

### Additional context

My system configuration is a NixOS flake over at [rien/nixos-config#580efa35](https://github.com/rien/nixos-config/tree/580efa35cb057682397f4227b4770ad25c02cb03). There are multiple machines configured, the server experiencing the crash was [space](https://github.com/rien/nixos-config/blob/580efa35cb057682397f4227b4770ad25c02cb03/machines/space/default.nix) and it was using [this custom module to configure nextcould](https://github.com/rien/nixos-config/blob/580efa35cb057682397f4227b4770ad25c02cb03/modules/nextcloud.nix). All links reference the commit that was currently deployed to the server.

### Notify maintainers

@schneefux  @bachp @globin @fpletz @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka), 22.05.20220413.ff9efb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-20.09.1721.896270d629e"`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169733
