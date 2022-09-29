From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/stage-1: follow mount options
Date: Thu, 29 Sep 2022 07:34:16 +0000
Message-ID: <193469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193469
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I was looking at following some [security configuration recommendations from ANSSI](https://www.ssi.gouv.fr/en/guide/configuration-recommendations-of-a-gnulinux-system/), I saw that `/var` was recommended to be `nosuid,nodev,noexec`. Since I didn't want it to be a separate partition, I opted for a bind mount:
```nix
{
  fileSystems."/var" = {
    options = [ "bind" "nosuid" "nodev" "noexec" ];
    device = "/var";
  };
}
```
But unfortunately, I didn't work. After a bit of debugging, I found that since `/var` is [needed for boot](https://github.com/NixOS/nixpkgs/blob/8ba120420fbdd9bd35b3a5366fa0206d8c99ade3/nixos/lib/utils.nix#L13-L14), and so is mounted while in stage-1 (initramfs), by Busybox. Unfortunately with busybox, bind-mounting ignores extra options, so `/var` would be bind-mounted with `rw,defaults`.

Some thing of note is that I found that systemd mount units would try to remount `/var` with the right options, but couldn't because the mount was in use.

The solution I'm proposing is that we remount with options right after mounting, still in stage-1, which seems to work.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193469
base-commit: eedee8f9e04f72d059e71224fea6bfee287940a0
