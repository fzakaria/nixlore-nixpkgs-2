From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk3: build with broadway backend
Date: Sat, 19 Dec 2020 18:33:23 +0000
Message-ID: <107211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The GDK Broadway backend provides support for displaying GTK+ applications in a web browser, using HTML5 and web sockets.
https://developer.gnome.org/gtk3/stable/gtk-broadway.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[pbb@onyx:~/proj/nixpkgs]$ git checkout feature/broadway~1
[...]

[pbb@onyx:~/proj/nixpkgs]$ nix path-info -Sh $(nix-build -A gtk3.out)
/nix/store/48sa93c5qcg73n6clgcmciflrjlxl2a7-gtk+3-3.24.23	 310.1M

[pbb@onyx:~/proj/nixpkgs]$ nix path-info -Sh $(nix-build -A gtk3.dev)
/nix/store/ahykrs8gjn07c0rqg4v3kxz98m2rkshy-gtk+3-3.24.23-dev	 935.3M

[pbb@onyx:~/proj/nixpkgs]$ git checkout feature/broadway
[...]

[pbb@onyx:~/proj/nixpkgs]$ nix path-info -Sh $(nix-build -A gtk3.out)
/nix/store/1dl53g6j64mv81z0rldy158241ypymc4-gtk+3-3.24.23	 310.2M

[pbb@onyx:~/proj/nixpkgs]$ nix path-info -Sh $(nix-build -A gtk3.dev)
/nix/store/6b9ynlkvn35hpa0znl45c1d47q48413r-gtk+3-3.24.23-dev	 935.5M

[pbb@onyx:~/proj/nixpkgs]$
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107211
base-commit: 1ae31afc4d480483cf3fd0d28897a32734dc0468
