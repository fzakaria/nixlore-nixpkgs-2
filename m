From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomecast: fix missing pixbuf module
Date: Sun, 07 Feb 2021 19:59:39 +0000
Message-ID: <112325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112325
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the following startup error:
```
[nix-shell:~]$ gnomecast
Traceback (most recent call last):
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/bin/..gnomecast-wrapped-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/lib/python3.8/site-packages/gnomecast.py", line 1571, in main
    arg_parse(sys.argv[1:], {'s':'subtitles', 'd':'device'}, caster.run, USAGE)
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/lib/python3.8/site-packages/gnomecast.py", line 1530, in arg_parse
    f(*f_args, **f_kwargs)
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/lib/python3.8/site-packages/gnomecast.py", line 420, in run
    self.build_gui()
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/lib/python3.8/site-packages/gnomecast.py", line 605, in build_gui
    win.set_icon(self.get_logo_pixbuf(color='#000000'))
  File "/nix/store/klbpnf8vnprcmm3d5f0i96gbv5asacih-gnomecast-1.9.11/lib/python3.8/site-packages/gnomecast.py", line 904, in get_logo_pixbuf
    pixbuf = GdkPixbuf.Pixbuf.new_from_stream(f, None)
gi.repository.GLib.Error: gdk-pixbuf-error-quark: Unrecognized image file format (3)
```
Caused by missing pixbuf module.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112325
base-commit: 91fe7257d35ec7dcffa6309cc891b5f88a334163
