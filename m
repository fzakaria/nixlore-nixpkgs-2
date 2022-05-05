From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt not starting guests on boot when onBoot = "ignore"
Date: Thu, 05 May 2022 05:53:22 +0000
Message-ID: <171623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171623
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
$ systemctl show --property=Environment libvirt-guests.service | rg ON_BOOT
Environment=LOCALE_ARCHIVE=/nix/store/g74c0in4mplc0j1vrs61mxyi09arm1y1-glibc-locales-2.34-115/lib/locale/locale-archive ON_BOOT=ignore ON_SHUTDOWN=shutdown PARALLEL_SHUTDOWN=1 PATH=/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/bin:/nix/store/wcj03nlvxsjrc1cmpl2nhpn80l5wvf8j-gawk-5.1.1/bin:/nix/store/dalj0k469vmm66kkmpai1gxvasfkg88y-libvirt-8.1.0/bin:/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/bin:/nix/store/c7062r0rh84w3v77pqwdcggrsdlvy1df-findutils-4.9.0/bin:/nix/store/bqkx3pi50phcglv0l551jhp96bq8njl0-gnugrep-3.7/bin:/nix/store/1442kn5q9ah0bhhqm99f8nr76diczqgm-gnused-4.8/bin:/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/bin:/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/sbin:/nix/store/wcj03nlvxsjrc1cmpl2nhpn80l5wvf8j-gawk-5.1.1/sbin:/nix/store/dalj0k469vmm66kkmpai1gxvasfkg88y-libvirt-8.1.0/sbin:/nix/store/hgl0ydlkgs6y6hx9h7k209shw3v7z77j-coreutils-9.0/sbin:/nix/store/c7062r0rh84w3v77pqwdcggrsdlvy1df-findutils-4.9.0/sbin:/nix/store/bqkx3pi50phcglv0l551jhp96bq8njl0-gnugrep-3.7/sbin:/nix/store/1442kn5q9ah0bhhqm99f8nr76diczqgm-gnused-4.8/sbin:/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/sbin SHUTDOWN_TIMEOUT=3 TZDIR=/nix/store/9l06npv9sp8avdraahzi4kqhcp607d8p-tzdata-2022a/share/zoneinfo
$ journalctl --unit libvirt-guests.service
-- Boot 06f9c93ddaec44eaa9c59b1ef93cf85c --
May 05 07:42:30 me systemd[1]: Starting Suspend/Resume Running libvirt Guests...
May 05 07:42:30 me libvirt-guests.sh[1723]: libvirt-guests is configured not to start any guests on boot
May 05 07:42:30 me systemd[1]: Finished Suspend/Resume Running libvirt Guests.
```
### Steps To Reproduce
1. Set the following configuration:
```nix
libvirtd = {
  enable = true;
  package = pkgs-master.libvirt;
  onBoot = "ignore";
  onShutdown = "shutdown";
}
```
3. `systemctl reboot`
4. No guests are started
5. Run `virsh autostart <vm>` to confirm VM should have automatically started
6. Open `virt-manager`
7. Now guests marked to start on boot start

### Expected behavior
Guests marked to boot on startup should start

### Additional context
`onBoot = "ignore"` doesn't seem to do what it says

### Notify maintainers
@fpletz @globin @lovesegfault

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220426.e10da1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220428_4bb111c`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171623
