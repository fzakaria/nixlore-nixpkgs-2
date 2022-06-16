From: "MichaelAkvo" <MichaelAkvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keybase-gui doesn't start
Date: Thu, 16 Jun 2022 12:01:44 +0000
Message-ID: <177872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177872
X-GitHub-Login: MichaelAkvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Simply installing `keybase-gui` doesn't allow it to start up. There's no visual indication as to what the error is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `keybase-gui`
2. Try to start keybase GUI from the desktop
3. ...

### Expected behavior

The keybase GUI to show up.

### Screenshots

`-`

### Additional context

First run

```sh
$ keybase-gui 
Keybase service doesn't seem to be running.
You might need to run: keybase service
Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check.
```

Setting `services.keybase.enable = true;` doesn't help as it doesn't show up in the units of the system nor of the user `systemctl [--user] list-unites | grep keybase`.

I had to actually run `keybase service`. Unfortunately, that didn't help either as the next error was 

```
$ keybase-gui 
Could not find kbfsfuse client in keybase status.
You might need to run: kbfsfuse
Set NIX_SKIP_KEYBASE_CHECKS=1 if you want to skip this check.
```

Setting `services.kbfs.enable = true;` doesn't help either - probably because the `keybase` service won't start. So I had to run `kbfsfuse` myself and finally it worked.

Is nix not able to install and start all the required services by simply installing `keybase-gui`?

### Notify maintainers

@avaq @rvolosatovs @puffnfresh @np @Br1ght0ne @shofius

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337100.7b38b03d76a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177872
