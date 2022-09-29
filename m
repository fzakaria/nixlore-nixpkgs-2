From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to use non-glibc nss modules when setting services.nscd.package = pkgs.unscd;
Date: Thu, 29 Sep 2022 14:48:10 +0000
Message-ID: <193535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193535
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to give `unscd` a go, and set `services.nscd.package = pkgs.unscd;`.

While `unscd` successfully starts up as `nscd.service`, it seems it's not able to discover the NSS modules we point it to via `LD_LIBRARY_PATH`.

Repro:

Configure your system like this:

```nix
{
  services.nscd.package = pkgs.unscd;
}
```


Try to run a query requiring a non-glibc NSS module:

```shell
$ systemd-run --pty --property=Type=oneshot --property=DynamicUser=yes --property=User=iamatest whoami
/run/current-system/sw/bin/whoami: cannot find name for user ID 63915
```

If I drop the `services.nscd.package` option, the call works:

```shell
$ systemd-run --pty --property=Type=oneshot --property=DynamicUser=yes --property=User=iamatest whoami
Running as unit: run-u882.service
Press ^] three times within 1s to disconnect TTY.
iamatest
```

cc @erikarvstedt @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193535
