From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to get EGL working with Intel integrated graphics
Date: Fri, 22 Apr 2022 13:36:03 +0000
Message-ID: <169792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169792
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm not really sure what's wrong with my system configuration but I'm unable to get EGL working under Wayland or Xorg when it was previously working some days ago. I'm on unstable so maybe I updated something that broke it?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure a system with Intel HD 4000 graphics using the following:
```nix
{ ... }: {
  environment = {
    variables = {
      MESA_GL_VERSION_OVERRIDE = "4.3";
    };
  };

  hardware = {
    opengl = {
      enable = true;
      driSupport = true;
      driSupport32Bit = true;
      extraPackages = with pkgs; [
        vaapiIntel
        vaapiVdpau
        libvdpau-va-gl
      ];
    };
  };
}
```
2. Run `eglinfo` in SwayWM:
```console
$ echo $DISPLAY $MESA_GL_VERSION_OVERRIDE $WAYLAND_DISPLAY
:0 4.3 wayland-1
$ eglinfo
...

Device platform:
eglinfo: eglInitialize failed
```

### Expected behavior
EGL should initialize

### Additional context
Normal OpenGL applications work (`glxinfo` reports fine and `glxgears` works)

### Notify maintainers
Not sure who'd be best to ping here since the OpenGL module & `vaapiIntel` package list no maintainers.
@primeos
@colemickens
@Synthetica9
@Ma27 
@abbradar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05.20220417.1ffba9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220420_9345b4e`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169792
