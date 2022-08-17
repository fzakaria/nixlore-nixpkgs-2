From: "hanckmann" <hanckmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting segmentation fault on running lxappearance
Date: Wed, 17 Aug 2022 11:34:57 +0000
Message-ID: <163760.c1217891392@nixpkgs.nixlore.dev>
In-Reply-To: <163760@nixpkgs.nixlore.dev>
References: <163760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163760#issuecomment-1217891392
X-GitHub-Login: hanckmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue and will fill in the bug report with more details.

### Describe the bug
lxappearance crashes when trying to start the application.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `lxappearance`
2. run lxappearance

### Expected behavior
The GUI application should start.

### Additional context
This is the output from the terminal:
```console
> lxappearance 
/nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/xlipjicsv9kcdkjba86yl9xrnvx721g7-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so)
Failed to load module: /nix/store/xlipjicsv9kcdkjba86yl9xrnvx721g7-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so
[1]    21649 segmentation fault (core dumped)  lxappearance
```

### Notify maintainers
@hinton @romildo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.05 (Quokka), 22.05.2485.3d47bbaa26e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(patrick): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
