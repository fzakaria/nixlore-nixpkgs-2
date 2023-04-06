From: "mradke" <mradke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: furtherance breaks on startup
Date: Thu, 06 Apr 2023 15:26:59 +0000
Message-ID: <225010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225010
X-GitHub-Login: mradke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run the furtherance time tracker the application crashes with:

```
thread 'main' panicked at 'Failed to retrieve template child. Please check that it has been bound and has a #[template_child] attribute.', /build/furtherance-1.6.0-vendor.tar.gz/gtk4/src/subclass/widget.rs:1305:17
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run furtherance from the unstable channel: `nix-shell -p furtherance --run "furtherance"`

### Expected behavior
I expected the application to start.

### Screenshots
n/a

### Additional context
This seems to be a problem with multiple gtk-rs applications at the moment. I think this is basically a duplicate of #219216 or #216770 but if I'm understanding it correctly the issue has to be addressed in each application separately.

### Notify maintainers

@CaptainJawZ 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9, NixOS, 22.11 (Raccoon), 22.11.3535.799d153e4f3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(radke): `""`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-unstable"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225010
