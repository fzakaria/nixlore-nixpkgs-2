From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `protontricks` refuses to open xorg windows: `nodrv_CreateWindow`
Date: Sun, 15 Oct 2023 13:46:47 +0000
Message-ID: <251056.c1763394771@nixpkgs.nixlore.dev>
In-Reply-To: <251056@nixpkgs.nixlore.dev>
References: <251056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251056#issuecomment-1763394771
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://forum.winehq.org/viewtopic.php?p=139472

This may be related to nvidia + libglvnd? I am still quite lost however.

```console
$ protontricks 1222680 shell
protontricks (WARNING): Steam library folder /mnt/scrap/Launchers/Steam not found. Protontricks might not have access to the directory.
protontricks (WARNING): Current Steam Runtime not recognized by Protontricks.
/nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiolibproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiolibproxy.so
/nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiognutls.so
/nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_get_source_tag
Failed to load module: /nix/store/qkph5n5i28pg3w794kw97n64adkvz91i-glib-networking-2.76.1/lib/gio/modules/libgiognomeproxy.so
/nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_hash_table_get_keys_as_array
Failed to load module: /nix/store/vq039xns51anqyns9b6zpbxq03k556vv-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
/nix/store/5xnqqy2mwn3c1kx3zq85virhpfbpz544-gvfs-1.50.6/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/5xnqqy2mwn3c1kx3zq85virhpfbpz544-gvfs-1.50.6/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/5xnqqy2mwn3c1kx3zq85virhpfbpz544-gvfs-1.50.6/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_source_tag
Failed to load module: /nix/store/5xnqqy2mwn3c1kx3zq85virhpfbpz544-gvfs-1.50.6/lib/gio/modules/libgvfsdbus.so
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20230212 - sha256sum: f0874557d8c79f21299cb2e69709cc7323ef5bc1bee457fe9585bb431d5a2c29 with wine-8.0 and WINEARCH=win64
Executing cd /mnt/games/Steam/steamapps/compatdata/1222680/pfx/dosdevices/c:
```
```console
$ DISPLAY=":1" WINEDEBUG=1 wine ~/Downloads/OriginSetup.exe
Authorization required, but no authorization protocol specified

022c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
022c:err:winediag:nodrv_CreateWindow L"The explorer process failed to start."
022c:err:systray:initialize_systray Could not create tray window
0224:err:winediag:gnutls_process_attach failed to load libgnutls, no support for encryption
0224:err:winediag:process_attach failed to load libgnutls, no support for pfx import/export
026c:fixme:oleacc:find_class_data unhandled window class: L"#32769"
026c:fixme:uiautomation:uia_get_providers_for_hwnd Override provider callback currently unimplemented.
026c:fixme:uiautomation:msaa_provider_GetPropertyValue Unimplemented propertyId 30024
026c:fixme:uiautomation:msaa_fragment_get_FragmentRoot 0000000000467168, 000000000021FA90: stub!
026c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
026c:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
026c:err:tabtip:wWinMain Failed to create hwnd!
0224:err:kerberos:kerberos_LsaApInitializePackage no Kerberos support, expect problems
0224:err:ntlm:ntlm_LsaApInitializePackage no NTLM support, expect problems
0224:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0224:err:winediag:nodrv_CreateWindow L"Make sure that your X server is running and that $DISPLAY is set correctly."
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023C4858.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023F4440.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023E6188.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023E6188.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023F4F50.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023E6188.
0224:err:d3d:wined3d_caps_gl_ctx_create Failed to create a window.
0224:err:d3d:wined3d_adapter_gl_init Failed to get a GL context for adapter 023E6188.
0224:fixme:ver:GetCurrentPackageId (01BCF218 00000000): stub
0224:fixme:ver:GetCurrentPackageId (01BCF2D4 00000000): stub
027c:fixme:kernelbase:AppPolicyGetThreadInitializationType FFFFFFFA, 081DFEF4
0224:fixme:netprofm:connection_point_Advise 0242B2F8, 023E8A94, 023E8AFC - semi-stub
0224:fixme:netprofm:list_manager_GetConnectivity 0242B2D8, 01BCF910
0298:fixme:toolhelp:CreateToolhelp32Snapshot Unimplemented: heap list snapshot
0298:fixme:toolhelp:Heap32ListFirst : stub
0298:fixme:ntdll:NtQuerySystemInformation info_class SYSTEM_PERFORMANCE_INFORMATION
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0298:err:bcrypt:key_asymmetric_create no encryption support
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0xf953cf31) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0xf95e9eb1) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0xf95a5de1) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70f9f331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70fc3331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70f34331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70f7f331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70ea1331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70eea331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x70ede331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x700fd331) stub
0224:fixme:font:NtGdiRemoveFontMemResourceEx (0x705bb331) stub
0224:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 01BCD318, 00000000 01BCD31C
0224:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 01BCD318 00000000 01BCD31C) returning a dummy value (current locale)
0224:fixme:nls:RtlGetThreadPreferredUILanguages 00000038, 01BCD318, 0A7D49F0 01BCD31C
0224:fixme:nls:get_dummy_preferred_ui_language (0x38 0x1000 01BCD318 0A7D49F0 01BCD31C) returning a dummy value (current locale)
0224:fixme:winsock:WSALookupServiceBeginW (01BCCFA0 0xff0 01BCCFE0) Stub!
```
