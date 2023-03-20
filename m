From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fractal-next refuses to run in nix shell
Date: Mon, 20 Mar 2023 10:08:39 +0000
Message-ID: <222165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222165
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When temporarily installing fractal-next with `nix shell nixpkgs#fractal-next` or launching with `nix run nixpkgs#fractal-next`, it throws these error:
```
2023-03-20T09:59:32.164734Z  INFO fractal::application: Fractal (org.gnome.Fractal)    
2023-03-20T09:59:32.164753Z  INFO fractal::application: Version: 5-alpha1 ()    
2023-03-20T09:59:32.164757Z  INFO fractal::application: Datadir: /nix/store/dj6b47vsy2w7bvh3nx6fh87zxw4yr4p2-fractal-next-5-alpha1/share/fractal    
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/cargo-deps-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
Haven't tried to install it though.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix run nixpkgs#fractal-next`
2. get the error

### Expected behavior
Fractal-next launches

### Notify maintainers

@NixOS/gnome @schuelermine

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.2-zen2, NixOS, 23.05 (Stoat), 23.05.20230310.0c4800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/hcyb3afl1n2mdd906yb32c9ivss28msd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222165
