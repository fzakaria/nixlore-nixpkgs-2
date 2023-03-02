From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fractal-next breaks on startup
Date: Thu, 02 Mar 2023 18:27:33 +0000
Message-ID: <219216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219216
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run `fractal` from `fractal-next` I get the following output:
```
2023-03-02T18:23:32.449048Z  INFO fractal::application: Fractal (org.gnome.Fractal)    
2023-03-02T18:23:32.449071Z  INFO fractal::application: Version: 5-alpha1 ()    
2023-03-02T18:23:32.449075Z  INFO fractal::application: Datadir: /nix/store/2mriqdv49r81klnmrv1dybfbr7c1b6qg-fractal-next-5-alpha1/share/fractal    
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/cargo-deps-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A fractal-next`
2. `./result/bin/fractal`

### Expected behavior
To not crash :upside_down_face: 

### Screenshots
n/a

### Additional context
Reproducible on `master` (0b47e5eaf2451ad2991cb7824b68d2287c018e85).

### Notify maintainers

@schuelermine 
from GNOME team (also maintainers of the package): @bobby285271 @hedning @jtojnar @dasj19 @maxeaubrey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.13, NixOS, 22.11 (Raccoon), 22.11.20230224.01db36b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/store/2qi4qi0ym0jfjha53amf129rx8bxv951-s4yj54mj335syxkh86c5y6qzn6j96c3i-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219216
