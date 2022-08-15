From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: All GOG Windows installers crash
Date: Mon, 15 Aug 2022 05:30:45 +0000
Message-ID: <186753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186753
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
All Windows GOG installers crash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Lutris
2. Log in to GOG
3. Install any game with the Wine runner (as long as the Lutris install script will run the GOG installer instead of using innoextract)

### Expected behavior
The GOG installer to launch and complete successfully.

### Additional context
<summery>
In Other Waters install output
```console
lutris-wrapper: /home/aidan/.local/share/lutris/runners/wine/lutris-7.2-2-x86_64/bin/wine
Started initial process 325 from /home/aidan/.local/share/lutris/runners/wine/lutris-7.2-2-x86_64/bin/wine /extrapool/aidan/lutris/cache/in-other-waters/gog/setup_in_other_waters_1.0.6_(43143).exe
Start monitoring process.
esync: up and running.
002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
002c:fixme:winediag:LdrInitializeThunk Lutris Wine 7.2 is a testing version containing experimental patches.
002c:fixme:winediag:LdrInitializeThunk Please don't report bugs about it on winehq.org and use https://github.com/lutris/wine/issues instead.
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\win32k.sys"
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgkrnl.sys"
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgmms1.sys"
006c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
006c:err:ole:StdMarshalImpl_MarshalInterface Failed to create ifstub, hr 0x80004002
006c:err:ole:CoMarshalInterface Failed to marshal the interface {6d5140c1-7436-11ce-8034-00aa006009fa}, hr 0x80004002
006c:err:ole:apartment_get_local_server_stream Failed: 0x80004002
0064:err:ole:com_get_class_object class {ff48dba4-60ef-4201-aa87-54103eef594e} not registered
0064:err:ole:com_get_class_object no class object {ff48dba4-60ef-4201-aa87-54103eef594e} could be created for context 0x1
0064:err:tabtip:create_uia_event_handler Failed to create IUIAutomation interface, hr 0x80040154
002c:err:wineboot:start_tabtip_process Unexpected termination of tabtip.exe - exit code -1
002c:err:virtual:virtual_setup_exception stack overflow 464 bytes in thread 002c addr 0x7fd77ce4595b stack 0x20e30 (0x20000-0x21000-0x220000)
wine: could not load kernel32.dll, status c0000135
Monitored process exited.
Initial process has exited (return code: 13568)
Exit with return code 13568
```
Boomerang X install output
```console
lutris-wrapper: /home/aidan/.local/share/lutris/runners/wine/lutris-7.2-2-x86_64/bin/wine
Started initial process 410 from /home/aidan/.local/share/lutris/runners/wine/lutris-7.2-2-x86_64/bin/wine /extrapool/aidan/lutris/cache/boomerang-x/gog/setup_boomerang_x_1.1_(50851).exe /SP- /NOCANCEL
Start monitoring process.
esync: up and running.
002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
002c:fixme:winediag:LdrInitializeThunk Lutris Wine 7.2 is a testing version containing experimental patches.
002c:fixme:winediag:LdrInitializeThunk Please don't report bugs about it on winehq.org and use https://github.com/lutris/wine/issues instead.
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\win32k.sys"
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgkrnl.sys"
0050:err:winedevice:ServiceMain Failed to load L"C:\\windows\\system32\\drivers\\dxgmms1.sys"
006c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
006c:err:ole:StdMarshalImpl_MarshalInterface Failed to create ifstub, hr 0x80004002
006c:err:ole:CoMarshalInterface Failed to marshal the interface {6d5140c1-7436-11ce-8034-00aa006009fa}, hr 0x80004002
006c:err:ole:apartment_get_local_server_stream Failed: 0x80004002
0064:err:ole:com_get_class_object class {ff48dba4-60ef-4201-aa87-54103eef594e} not registered
0064:err:ole:com_get_class_object no class object {ff48dba4-60ef-4201-aa87-54103eef594e} could be created for context 0x1
0064:err:tabtip:create_uia_event_handler Failed to create IUIAutomation interface, hr 0x80040154
002c:err:wineboot:start_tabtip_process Unexpected termination of tabtip.exe - exit code -1
002c:err:virtual:virtual_setup_exception stack overflow 464 bytes in thread 002c addr 0x7f0bf2c4595b stack 0x20e30 (0x20000-0x21000-0x220000)
wine: could not load kernel32.dll, status c0000135
Monitored process exited.
Initial process has exited (return code: 13568)
Exit with return code 13568
```
</details
### Notify maintainers
@Madouura

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/81n8nsw647gapqxy3q2qfkss5iw8940b-nix-info
copying path '/nix/store/81n8nsw647gapqxy3q2qfkss5iw8940b-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.20220807.3c8a5fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186753
