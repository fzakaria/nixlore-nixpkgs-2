From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: J interpreter cannot find QT
Date: Thu, 09 Sep 2021 15:48:43 +0000
Message-ID: <137196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137196
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to the j derivation: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/j/default.nix

### Describe the bug
The `j` interpreter (`jconsole` from above) cannot find `qt`

### Steps To Reproduce
1. `nix-shell -p j`
2. run `jconsole`
3. Now ask `j` if it can find qt by inputting `IFQT` in the prompt. We expect a `1` but a `0` is returned. For example:
```sh
╰─λ nix-shell -p j

[nix-shell:~]$ jconsole
   IFQT
0
```
4. Besides 3, this behavior prevents all calls to `wd` (the window driver library). For example none of the `wd` demos for gui programming [here](https://github.com/jsoftware/demos_wd) will run. Instead value errors will be returned
```
|value error: wd
|       wd IFQT{::PLOTDEMO;~PLOTDEMOJN
```

### Expected behavior
The `j` `wd` works and `IFQT` return `1`

### Additional context
This mailing list seems relevant: https://www.mail-archive.com/programming@forums.jsoftware.com/msg29283.html
It might be that `jconsole` doesn't support `qt` at all and a new derivation is required to package `jqt`. I honestly don't know `j` well enough to know.

### Notify maintainers
@Synthetica9 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
╰─λ nix-shell -p nix-info --run "nix-info -m"                                                                                                                         0 (10:56.848)
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.1970.11c662074e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.1970.11c662074e2, unstable-21.11pre304626.8ecc61c91a5"`
 - channels(doyougnu): `"home-manager-21.05, pkgs-21.11pre304920.dd98b100651"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137196
