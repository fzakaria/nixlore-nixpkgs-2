From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Cargo packages
Date: Tue, 15 Aug 2023 09:27:52 +0000
Message-ID: <249306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249306
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set nixpkgs channel to unstable
2. In `nix repl` run:
```cmd
nix-repl> pkgs = import <nixpkgs> {}
nix-repl> pkgs.cargo-component
nix-repl> pkgs.cargo-about
nix-repl> pkgs.pods
nix-repl> pkgs.pot
nix-repl> pkgs.asusctl
nix-repl> pkgs.owmods-cli
nix-repl> pkgs.wezterm
nix-repl> pkgs.windmill
nix-repl> pkgs.popsicle
nix-repl> pkgs.rtz
nix-repl> pkgs.catfs
```
### Build log

Please run yourself in nix repl to see all builds fail because of error messages like this:
```
       error: opening file '/nix/store/d0k9saw4m810b34jjbdfflfpjmg0vs92-nodrop-0.1.14.drv': No such file or directory
       error: opening file '/nix/store/cgsklvcykkss33zka0b046gf1nl4y553-rustix-0.38.4.drv': No such file or directory
       error: opening file '/nix/store/mkhxrm2j8sxg0a71s85bnz57ldbyxmcq-proc-macro-crate-1.3.1.drv': No such file or directory
       error: opening file '/nix/store/llm3qd9rrp1win5zrnrfp46bmpm8njvr-line_drawing-0.8.1.drv': No such file or directory
       error: opening file '/nix/store/hk97smz5w5xbbxqi3qz278ym1k0f6qg1-systemd-zbus-0.1.0.drv': No such file or directory
       error: opening file '/nix/store/94i4s24lp31id1sdxyp7i2866yv7qr1m-time-0.3.23.drv': No such file or directory
```
### Additional context

I first noticed the problem when trying to rebuild my configuration. Possibly a lot more packages than the ones I've listed are affected, so this should be marked as high priority. It seems the hashes are not calculated properly because it seems I can build the packages manually in the same versions:
```
nix-repl> :b pkgs.time.overrideAttrs(o: {version = "0.3.23";})

This derivation produced the following outputs:
  out -> /nix/store/5ni93b9cd306q9vm0rjgqgldsjg2hf2h-time-0.3.23

nix-repl> pkgs.time.overrideAttrs(o: {version = "0.3.23";})
«derivation /nix/store/zzh8g66q00gcjvbqpjkbw7q1nz75vibk-time-0.3.23.drv»
```
### Notify maintainers
Since this probably involves the rustPlatform builders I am notifying the rust team:

@figsoda
@mic92
@tjni
@winter
@zowoq

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230804.18036c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos, nur"`
 - nixpkgs: `/nix/store/d42v5grfq77vr10r336kks0qjp0wij8d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249306
