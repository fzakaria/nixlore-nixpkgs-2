From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging Request] nextcloud-client-nautilus
Date: Tue, 05 Sep 2023 12:57:52 +0000
Message-ID: <187774.c1706572468@nixpkgs.nixlore.dev>
In-Reply-To: <187774@nixpkgs.nixlore.dev>
References: <187774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187774#issuecomment-1706572468
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @langfingaz please have a look at my own workaround-module: https://github.com/Stunkymonkey/nixos/blob/master/profiles/nautilus/default.nix

Many thanks for sharing this @Stunkymonkey! However, after adding the following lines from your config to mine, the nextcloud-client integration is still not working for me:

```nix
    environment.sessionVariables.NAUTILUS_4_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";
    environment.pathsToLink = [
      "/share/nautilus-python/extensions"
    ];
```

I don't quite understand these two lines. I thought, that the second one would create a symlink at `/run/current-system/sw/share/nautilus-python/extensions`, but on my system this is just an empty folder:

```shell
stat /run/current-system/sw/share/nautilus-python/extensions
```
```
  File: /run/current-system/sw/share/nautilus-python/extensions
  Size: 0         	Blocks: 0          IO Block: 4096   directory
Device: 0,29	Inode: 2768760     Links: 1
Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2023-09-05 14:33:42.751447432 +0200
Modify: 1970-01-01 01:00:01.000000000 +0100
Change: 2023-09-05 14:33:42.255447738 +0200
 Birth: 2023-09-05 14:33:40.822448608 +0200
```

And as I am using the GNOME desktop, I think that your first line has no effect for me as this is set in a GNOME related nix file already:

https://github.com/NixOS/nixpkgs/blob/5a6cd93cb5b9a0e1c60a823cd51496395b7b9f1b/nixos/modules/services/x11/desktop-managers/gnome.nix#L516
