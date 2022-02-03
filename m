From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio fails to install if override disables systemd
Date: Thu, 03 Feb 2022 21:45:06 +0000
Message-ID: <158046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158046
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Trying to override `useSystemd` in `pulseaudio` fails.

```
  pulseaudio = pkgs.pulseaudio.override {
      useSystemd = false;
    };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add [the below block to a system configuration](https://github.com/johnrichardrinehart/JohnOS/blob/3a611007de2035bd96231c6c918cb39003e5c7b3/users/common.nix#L326-L328) (confirmed in `21.11` and `nixos-unstable`
```
  pulseaudio = pkgs.pulseaudio.override {
      useSystemd = false;
    };

   environment.systemPackages = [ pulseaudio ];
```

### Expected behavior

I should get a build of `pulseaudio` with all of the binary tools that I need (like `pactl`) without having the `pulseaudio` systemd service/socket that conflicts with `pipewire`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

You can see a failed build of such a system [here](https://github.com/johnrichardrinehart/JohnOS/actions/runs/1791628365).

### Notify maintainers

@lovek323 @civodul @Mic92 @dtzWill (common people on the `git blame pkgs/servers/pulseaudio/default.nix` besides Eelco).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.5, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220202_fcb3344`
 - channels(root): `"nixos-22.05.20220202.554d2d8"`
 - nixpkgs: `/nix/store/pi099gbqmvjaqk6d77c9r9g08mm70w8b-source`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158046
