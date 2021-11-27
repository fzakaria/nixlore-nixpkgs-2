From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd confinement does not work well with UMask=0077 + non-root user
Date: Sat, 27 Nov 2021 22:40:40 +0000
Message-ID: <147599.c980801443@nixpkgs.nixlore.dev>
In-Reply-To: <147599@nixpkgs.nixlore.dev>
References: <147599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147599#issuecomment-980801443
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd, that's the reason why I'm usually relaxing `UMask` to `066` in the services I maintain using bind mounting (eg. [transmission](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/torrent/transmission.nix#L281-L283), [syncoid](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/backup/syncoid.nix#L409-L411), [sourcehut](https://github.com/ju1m/nixpkgs/blob/5f56892d6249b54c65d24284022506734f5762bb/nixos/modules/services/misc/sourcehut/service.nix#L47-L51), [freeciv](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/games/freeciv.nix#L133-L135), [biboumi](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/networking/biboumi.nix#L211), [croc](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/networking/croc.nix#L67-L69), [tor](https://github.com/NixOS/nixpkgs/blob/9c191ebcdfe917043195c54ab6ae8e934434fe7b/nixos/modules/services/security/tor.nix#L998)).

@aszlig, AFAICS `UMask=` is used for all the directories created by `systemd`'s bound paths, this includes the previously non-existent intermediary directories, and the target directory but on the host only.
For example, with this config in `nginx.service`:
```nix
BindPaths = ["/nix/store:/var/lib/parent/test"];
UMask = lib.mkForce "077";
```

```shell
$ sudo ls -al /var/lib/parent                                                                    
drwx------  3 root root  3 nov.  27 23:30 .                                                           
drwxr-xr-x 54 root root 58 nov.  27 23:30 ..                                                          
drwx------  2 root root  2 nov.  27 23:30 test
```
```shell
$ sudo nsenter -a -t "$(systemctl show --property MainPID --value nginx.service)" ls -al /var/lib/parent  
drwx------    3 root root       3 nov.  27 23:30 .                                                    
drwxr-xr-x   54 root root      58 nov.  27 23:30 ..                                                   
drwxrwxr-t 8924 root nixbld 36906 nov.  27 23:30 test
```
