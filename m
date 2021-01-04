From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Mon, 04 Jan 2021 15:56:30 +0000
Message-ID: <108400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Caprine](https://github.com/sindresorhus/caprine) is a third-party Facebook messenger client with a beautiful UI and features to enhance the privacy of users.
As an NodeJS-Electron application, the build-from-source attempt suffer from NPM trying to download Electron at build time, and the binary build can serve as a workaround.

Update:
Closes #90375

###### Known issue

~~Crash when doing things involving "open files with file manager", complaining:~~
```
WARNING: Kernel has no file descriptor comparison support: Function not implemented

(caprine:22216): GLib-GIO-ERROR **: 05:53:43.885: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)

```
~~Tried adding some Gnome-related packages to extraPagkages, but it doesn't solve the problem. It has been mentioned [on NixOS Discourse](https://discourse.nixos.org/t/failure-appimage-run-with-gsetting/4403).~~

~~This is common on AppImages, and is also happen when executing using appimage-run.~~

~~Nevertheless, drag-and-drop of files still work, which can serve as a workaround to the problem above.~~

__Solved__ after referencing [dtzWill's work on minetime](https://github.com/NixOS/nixpkgs/blob/48feb84a9d91ac2601ac33e660d9f6c76f476a1e/pkgs/applications/office/minetime/default.nix#L31-L34) and add
```Nix
appimageTools.wrapType2 {
# ...
  profile = ''
    export LC_ALL=C.UTF-8
    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
  '';
# ...
}
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) (The binary build from AppImage works. I don't have Mac with me, so I cannot test the dmg part.)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108400
base-commit: d893b16bf9384ad71e7b278167c7a982de5b07a1
