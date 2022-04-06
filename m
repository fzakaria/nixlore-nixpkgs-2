From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium coredump on wayland screenshare
Date: Wed, 06 Apr 2022 12:37:03 +0000
Message-ID: <167526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167526
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Chromium coredumps on wayland/sway when trying to share a screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use sway/wayland
2. start `chromium --enable-features=UseOzonePlatform --ozone-platform=wayland`
3. visit "https://www.webrtc-experiment.com/Pluginfree-Screen-Sharing/"
4. Click on "share screen"
5. Click anywhere
6. Core-Dump

### Expected behavior
A selector for the screen to share should appear

### Additional context
According chromium setting:
```
chrome://flags/#enable-webrtc-pipewire-capturer = enabled
```
According nixos configuration:
```
  xdg.portal = { 
    enable = true;
    wlr = { 
      enable = true;
      settings = { 
        screencast = { 
          max_fps = 30; 
          chooser_type = "simple";
          chooser_cmd = "${pkgs.slurp}/bin/slurp -f %o -or";
        };
      };  
    };  
    gtkUsePortal = true; # does not seem to affect the issue. Same with this setting disabled.
  };  


```
Console output when the error occurs:
```
[191680:191711:0406/150359.461672:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[191680:191711:0406/150359.461712:ERROR:select_file_dialog_linux_portal.cc(242)] Failed to read portal version property
[191720:191720:0406/150359.472635:ERROR:gl_surface_egl.cc(1405)] EGL display query failed with error EGL_BAD_PARAMETER
[191720:191720:0406/150359.472775:ERROR:gl_surface_egl.cc(1430)] eglInitialize Default failed with error EGL_BAD_DISPLAY
[191720:191720:0406/150359.472840:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[191720:191720:0406/150359.474047:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
[191680:191680:0406/150359.496758:ERROR:cursor_loader.cc(116)] Failed to load a platform cursor of type kNull
[191776:191776:0406/150359.543208:ERROR:gl_surface_egl.cc(1405)] EGL display query failed with error EGL_BAD_PARAMETER
[191776:191776:0406/150359.543331:ERROR:gl_surface_egl.cc(1430)] eglInitialize Default failed with error EGL_BAD_DISPLAY
[191776:191776:0406/150359.543393:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[191776:191776:0406/150359.546580:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
[191680:191796:0406/150359.554448:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[191680:191796:0406/150359.555528:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[191680:191796:0406/150359.556719:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[191680:191680:0406/150359.560628:ERROR:system_web_app_manager.cc(320)] Exceeded SWA install retry attempts.  Skipping installation, will retry on next OS update or when locale changes.
[191816:191816:0406/150359.571755:ERROR:gl_surface_egl.cc(1405)] EGL display query failed with error EGL_BAD_PARAMETER
[191816:191816:0406/150359.571857:ERROR:gl_surface_egl.cc(1430)] eglInitialize Default failed with error EGL_BAD_DISPLAY
[191816:191816:0406/150359.571934:ERROR:gl_ozone_egl.cc(20)] GLSurfaceEGL::InitializeOneOff failed.
[191816:191816:0406/150359.573569:ERROR:viz_main_impl.cc(188)] Exiting GPU process due to errors during initialization
[191828:191828:0406/150359.601234:ERROR:sandbox_linux.cc(377)] InitializeSandbox() called with multiple threads in process gpu-process.
[191680:191680:0406/150405.624912:ERROR:cursor_loader.cc(116)] Failed to load a platform cursor of type kHand
[191680:191680:0406/150409.571176:ERROR:egl_dmabuf.cc(296)] Unable to load EGL entry functions.
[0406/150409.602465:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0406/150409.607672:ERROR:process_memory_range.cc(75)] read out of range
/home/dse/bin/chromium-wayland: line 6: 191680 Segmentation fault      (core dumped) chromium --enable-features=UseOzonePlatform --ozone-platform=wayland

```
Also this works fine with firefox-wayland and used to work with chromium.

### Notify maintainers

@primeos
@danielfullmer
@Frostman

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0-zen1, NixOS, 22.05 (Quokka), 22.05pre366144.bc4b9eef3ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(dse): `""`
 - channels(root): `"nixos, nixos-stable-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167526
