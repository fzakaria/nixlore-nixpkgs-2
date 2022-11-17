From: "stratdev3" <stratdev3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman.socket failed when running podman with -v $XDG_RUNTIME_DIR/podman/podman.sock
Date: Thu, 17 Nov 2022 09:45:07 +0000
Message-ID: <201538.c1318360591@nixpkgs.nixlore.dev>
In-Reply-To: <201538@nixpkgs.nixlore.dev>
References: <201538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201538#issuecomment-1318360591
X-GitHub-Login: stratdev3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ```console 
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.05 (Quokka), 22.05.4243.814f8f3363c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

The output log of the error is reporting problem with systemd socket limit

```console 
[user@system:~]$ journalctl
Nov 17 10:07:08 nixos systemd[922]: Failed to start Podman API Service.
Nov 17 10:07:08 nixos systemd[922]: podman.socket: Trigger limit hit, refusing further activation.
Nov 17 10:07:08 nixos systemd[922]: podman.socket: Failed with result 'trigger-limit-hit'.
```

As suggest in another [os thead](https://bugs.archlinux.org/task/62248#comment181783), trying to override some systemd socker config does not fix the bug..

```console 
[user@system:~]$ cat /etc/nixos/configuration.nix
systemd.user.sockets.podman.socketConfig = {
  TriggerLimitIntervalSec=0;
  TriggerLimitBurst=0;
};
```
