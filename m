From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] turbovnc: init at 2.2.5
Date: Thu, 18 Feb 2021 23:23:23 +0000
Message-ID: <113657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113657
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`turbovnc` is a VNC server + client forked from TightVNC, and made by the makers of `libjpeg-turbo` and `virtualgl`.

A key point about it is that it integrates 3D software rendering via mesa/swrast (in which case `virtualgl` is then unnecessary), allowing to run 3D programs easily on the VNC server.

**How to test:**

To run the server, run either:

* `vncserver`, a wrapper script, which asks to set a password set in your home dir, determines default settings and backgrounds itself
* run what that wrapper script starts (see `ps aux | grep Xvnc`), which looks like e.g.
  ```sh
  Xvnc :4 \
  -httpd /nix/store/4fbj9mlyhw8ypayf0pyyd7zgb831p7gp-turbovnc-2.2.5/share/turbovnc/classes \
  -auth /root/.Xauthority \
  -geometry 1240x900 \
  -depth 24 \
  -rfbwait 120000 \
  -rfbauth ~/.vnc/passwd \
  -x509cert ~/.vnc/x509_cert.pem \
  -x509key ~/.vnc/x509_private.pem \
  -rfbport 5904 \
  -deferupdate 1 \
  -verbose
  ```

Note the port in `-rfbport 5904` and the `:4` to choose a free X display.

(I added the `-verbose`, it's useful to see errors, e.g. I could see in there that software rendering didn't work before I added the path to mesa swrast, such as: `(EE) AIGLX error: dlopen of /var/empty/lib64/dri/swrast_dri.so failed (/var/empty/lib64/dri/swrast_dri.so: cannot open shared object file: No such file or directory`).

To run the server, run `vncviewer` (it's a GUI, but also accepts CLI arguments).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113657
base-commit: 60031a1e954b272ad47872326696e1a1c1422051
