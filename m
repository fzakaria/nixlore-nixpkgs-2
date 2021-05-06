From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kinect-audio-setup: init at 0.5
Date: Thu, 06 May 2021 04:29:24 +0000
Message-ID: <121881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121881
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

kinect-audio-setup is a small project with a single binary who's role is to upload a Kinect firmware on Kinect v1 devices.
This tool will automatically flash my Kinect using a udev rule.
~~I haven't tested yet whether the flash persists after a reboot.~~ It does.

The firmware must be downloaded manually from Microsoft. This information is provided using the `requireFile` derivation.

To use this in your configuration, add the following:
```
{
  # ...
  services.udev.packages = [ pkgs.kinect-audio-setup ];
  # ...
}
```
The supported devices by kinect-audio-setup are:
- `045e:02ad`
- `045e:02bb` (this is one that I use and tested)

![2021-05-06-00 03 50](https://user-images.githubusercontent.com/20448408/117241505-4faefb00-ae01-11eb-9e9a-f797d59addb7.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121881
base-commit: ce849751964fd2842b30e752c2394ed181d0e921
