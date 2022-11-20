From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gephi can't initialize graph window
Date: Sun, 20 Nov 2022 09:06:56 +0000
Message-ID: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I tried several versions of gephi from nixos-20.03, nixos-21.11 and current master(1c8216d074). All have the same fatal issue: window stuck with 'initializing...' caption and no graph is displayed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gephi
2. Load example graph
3. Observe no drawing is shown.


### Additional context
I found precisely the same issue upstream. https://github.com/gephi/gephi/issues/2189
Both proposed solutions (setting either MESA_LOADER_DRIVER_OVERRIDE=i965 or LIBGL_ALWAYS_SOFTWARE=1) work for me. 

### Notify maintainers
@Radvendii

### Metadata

```console
% nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                         ~/nixpkgs 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/opt/nixpkgs`
```

```
% glxinfo
name of display: :1
display: :1  screen: 0
direct rendering: Yes
server glx vendor string: SGI
server glx version string: 1.4
server glx extensions:
    GLX_ARB_create_context, GLX_ARB_create_context_no_error, 
    GLX_ARB_create_context_profile, GLX_ARB_create_context_robustness, 
    GLX_ARB_fbconfig_float, GLX_ARB_framebuffer_sRGB, GLX_ARB_multisample, 
    GLX_EXT_create_context_es2_profile, GLX_EXT_create_context_es_profile, 
    GLX_EXT_fbconfig_packed_float, GLX_EXT_framebuffer_sRGB, 
    GLX_EXT_import_context, GLX_EXT_libglvnd, GLX_EXT_no_config_context, 
    GLX_EXT_texture_from_pixmap, GLX_EXT_visual_info, GLX_EXT_visual_rating, 
    GLX_INTEL_swap_event, GLX_MESA_copy_sub_buffer, GLX_OML_swap_method, 
    GLX_SGIS_multisample, GLX_SGIX_fbconfig, GLX_SGIX_pbuffer, 
    GLX_SGIX_visual_select_group, GLX_SGI_make_current_read, 
    GLX_SGI_swap_control
...
```

```
% lspci | grep -i vga                                                                                                                                                                                               
00:02.0 VGA compatible controller: Intel Corporation CometLake-U GT2 [UHD Graphics] (rev 02)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202025
