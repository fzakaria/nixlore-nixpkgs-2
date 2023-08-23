From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `protontricks` refuses to open xorg windows: `nodrv_CreateWindow`
Date: Wed, 23 Aug 2023 23:01:53 +0000
Message-ID: <251056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251056
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

~~May be related to `winetricks`. As the gui for `protontricks` works correctly until it hits the `winetricks` portion.~~

This is very likely just at the wine level. Running `protontricks <appid> shell` then `wine example.exe` causes the same error.

Full logs
```
 protontricks-launch --appid 284160 /home/sofi/Downloads/BeamMP_Installer.exe
protontricks (WARNING): Steam library folder /mnt/scrap/Launchers/Steam not found. Protontricks might not have access to the directory.
protontricks (WARNING): Steam library folder /mnt/scrap/Launchers/Steam not found. Protontricks might not have access to the directory.
protontricks (WARNING): Current Steam Runtime not recognized by Protontricks.
/nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiolibproxy.so
/nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiognutls.so
/nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/x56c85zcq6xlnvhwc2ksk4izma5bi3zy-glib-networking-2.76.1/lib/gio/modules/libgiognomeproxy.so
/nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/ysj1wc9q08gfrdk9ylncdx3r986vfqkj-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/k10b8lrhsslsimd1p1ldf8f9vyhynch0-gvfs-1.50.6/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k10b8lrhsslsimd1p1ldf8f9vyhynch0-gvfs-1.50.6/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/k10b8lrhsslsimd1p1ldf8f9vyhynch0-gvfs-1.50.6/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/k10b8lrhsslsimd1p1ldf8f9vyhynch0-gvfs-1.50.6/lib/gio/modules/libgvfsdbus.so
fsync: up and running.
wine: Using setpriority to control niceness in the [-10,10] range
0034:fixme:winediag:LdrInitializeThunk wine-staging 8.0 is a testing version containing experimental patches.
0034:fixme:winediag:LdrInitializeThunk Please mention your exact version when filing bug reports on winehq.org.
0078:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0078:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0078:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
0078:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
Authorization required, but no authorization protocol specified

00e8:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
00e8:err:winediag:nodrv_CreateWindow L"The explorer process failed to start."
00e8:err:systray:initialize_systray Could not create tray window
0138:fixme:oleacc:find_class_data unhandled window class: L"#32769"
0138:fixme:uiautomation:uia_get_providers_for_hwnd Override provider callback currently unimplemented.
0138:fixme:uiautomation:msaa_provider_GetPropertyValue Unimplemented propertyId 30024
0138:fixme:uiautomation:msaa_fragment_get_FragmentRoot 000000000047EAB8, 000000000021FA90: stub!
0138:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0138:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
0138:err:tabtip:wWinMain Failed to create hwnd!
0024:fixme:thread:GetThreadUILanguage : stub, returning default language.
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 00000000 005ED9A8
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 00000000 005ED9A8) returning a dummy value (current locale)
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 015F19B0 005ED9A8
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 015F19B0 005ED9A8) returning a dummy value (current locale)
0024:fixme:nls:RtlSetThreadPreferredUILanguages 4, 005ED990, 005ED99C
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 00000000 005ED9A4
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 00000000 005ED9A4) returning a dummy value (current locale)
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 015F19C8 005ED9A4
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 015F19C8 005ED9A4) returning a dummy value (current locale)
0024:fixme:nls:RtlSetThreadPreferredUILanguages 0, 00000000, 005ED99C
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 00000000 005ED9A4
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 00000000 005ED9A4) returning a dummy value (current locale)
0024:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 005ED97C, 015F19C8 005ED9A4
0024:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 005ED97C 015F19C8 005ED9A4) returning a dummy value (current locale)
0024:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0024:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
014c:fixme:thread:GetThreadUILanguage : stub, returning default language.
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 00000000 0092D9F4
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 00000000 0092D9F4) returning a dummy value (current locale)
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 01A2A680 0092D9F4
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 01A2A680 0092D9F4) returning a dummy value (current locale)
014c:fixme:nls:RtlSetThreadPreferredUILanguages 4, 0092D9DC, 0092D9E8
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 00000000 0092D9F0
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 00000000 0092D9F0) returning a dummy value (current locale)
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 01A2A698 0092D9F0
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 01A2A698 0092D9F0) returning a dummy value (current locale)
014c:fixme:nls:RtlSetThreadPreferredUILanguages 0, 00000000, 0092D9E8
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 00000000 0092D9F0
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 00000000 0092D9F0) returning a dummy value (current locale)
014c:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 0092D9C8, 01A2A698 0092D9F0
014c:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 0092D9C8 01A2A698 0092D9F0) returning a dummy value (current locale)
014c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
014c:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
014c:fixme:wtsapi:WTSRegisterSessionNotification Stub 00000000 0x00000000
014c:fixme:uxtheme:BufferedPaintInit Stub ()
014c:fixme:win:DisableProcessWindowsGhosting : stub
014c:fixme:graphics:ShutdownBlockReasonDestroy (00000000): stub
014c:fixme:graphics:ShutdownBlockReasonCreate (00000000, L"Installing"): stub
014c:fixme:graphics:ShutdownBlockReasonDestroy (00000000): stub
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `protontricks <appid> shell` then `wine abc.exe` or use `protontricks-launch --appid <appid> abc.exe`.
2. See the above logs.

### Expected behavior
A clear and concise description of what you expected to happen.

It launches wine programs correctly.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

An older Discourse post from last year hitting the same issue: https://discourse.nixos.org/t/cannot-use-wine-graphical-interface-using-protontricks/23038

### Notify maintainers

@kira-bruneau

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230712.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/jb8girm4k5db0waqv9qrd60xhq62x8iv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251056
