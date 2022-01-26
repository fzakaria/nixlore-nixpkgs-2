From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/wine: fix gecko check and diskSize type
Date: Wed, 26 Jan 2022 09:58:32 +0000
Message-ID: <156200.c1022041365@nixpkgs.nixlore.dev>
In-Reply-To: <156200@nixpkgs.nixlore.dev>
References: <156200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156200#issuecomment-1022041365
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the tests again including #153932.

The new test `winePackages-wayland` succeeds, but `wineWowPackages-wayland` fails:
```
machine # wine: created the configuration directory '/root/.wine'
machine # 002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # 0048:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # 0050:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # wine: Unhandled page fault on execute access to 00007FDA45A0FA80 at address 00007FDA45A0FA80 (thread 0048), starting debugger...
```
  Details
```
machine # [    6.361949] systemd[1]: Startup finished in 2.790s (kernel) + 3.570s (userspace) = 6.361s.
(finished: waiting for unit multi-user.target, in 7.00 seconds)
machine: must succeed: bash -c 'wine /nix/store/0wqs6a0ifvdw2qkl2y5cim1s01kalap2-hello-i686-w64-mingw32-2.10/bin/hello.exe 2> >(tee wine-stderr >&2)'
machine # wine: created the configuration directory '/root/.wine'
machine # 002c:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # 0048:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # 0050:fixme:actctx:parse_depend_manifests Could not find dependent assembly L"Microsoft.Windows.Common-Controls" (6.0.0.0)
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # wine: Unhandled page fault on execute access to 00007FDA45A0FA80 at address 00007FDA45A0FA80 (thread 0048), starting debugger...
machine # 0048:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 68 88" (2)
machine # Read the Wine Developers Guide on how to set up winedbg or another debugger
machine # wine: Unhandled page fault on execute access to 00007F09BAE7BA80 at address 00007F09BAE7BA80 (thread 0050), starting debugger...
machine # 0050:err:seh:start_debugger Couldn't start debugger L"winedbg --auto 76 88" (2)
machine # Read the Wine Developers Guide on how to set up winedbg or another debugger
machine # 0040:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
machine # 0040:err:winediag:nodrv_CreateWindow The explorer process failed to start.
machine # 002c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
machine # 002c:err:winediag:nodrv_CreateWindow The explorer process failed to start.
machine # [    7.536116] dbus-daemon[750]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service' requested by ':1.2' (uid=0 pid=898 comm="C:\windows\system32\winedevice.exe                " label="kernel")
machine # [    7.550101] systemd[1]: Starting Disk Manager...
machine # [    7.660975] udisksd[907]: udisks daemon version 2.9.4 starting
machine # [    7.683455] dhcpcd[657]: eth0: Router Advertisement from fe80::2
machine # [    7.683902] dhcpcd[657]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [    7.684383] dhcpcd[657]: eth0: adding route to fec0::/64
machine # [    7.684762] dhcpcd[657]: eth0: adding default route via fe80::2
machine # [    7.685520] udisksd[907]: Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: No such file or directory. Using the built-in config
machine # 0084:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
machine # 0084:err:winediag:nodrv_CreateWindow The explorer process failed to start.
machine # [    7.822507] dbus-daemon[750]: [system] Activating via systemd: service name='org.freedesktop.PolicyKit1' unit='polkit.service' requested by ':1.3' (uid=0 pid=907 comm="/nix/store/73xsyv7lvx2jdda77n5fhmch7yyq07rv-udisks" label="kernel")
machine # [    7.838972] systemd[1]: Starting Authorization Manager...
machine # [    7.970099] polkitd[911]: Started polkitd version 0.120
machine # [    8.247999] polkitd[911]: Loading rules from directory /etc/polkit-1/rules.d
machine # [    8.248555] polkitd[911]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [    8.252401] polkitd[911]: Finished loading, compiling and executing 2 rules
machine # [    8.254494] dbus-daemon[750]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
machine # [    8.255065] systemd[1]: Started Authorization Manager.
machine # [    8.255913] polkitd[911]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [    8.385818] dbus-daemon[750]: [system] Successfully activated service 'org.freedesktop.UDisks2'
machine # [    8.388403] systemd[1]: Started Disk Manager.
machine # [    8.389523] udisksd[907]: Acquired the name org.freedesktop.UDisks2 on the system message bus
machine # 0084:err:setupapi:SetupDefaultQueueCallbackW copy error 1812 L"@C:\\windows\\system32\\drivers\\wineusb.sys,-1" -> L"C:\\windows\\inf\\wineusb.inf"
machine # 008c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
machine # 008c:err:winediag:nodrv_CreateWindow The explorer process failed to start.
machine # 00ac:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
machine # 00ac:err:winediag:nodrv_CreateWindow The explorer process failed to start.
machine # wine: configuration in L"/root/.wine" has been updated.
(finished: must succeed: bash -c 'wine /nix/store/0wqs6a0ifvdw2qkl2y5cim1s01kalap2-hello-i686-w64-mingw32-2.10/bin/hello.exe 2> >(tee wine-stderr >&2)', in 17.16 seconds)
machine: must succeed: bash -c 'wine /nix/store/i68pcsdkflphlk3smpc0n6i348x58xiq-hello-x86_64-w64-mingw32-2.10/bin/hello.exe 2> >(tee wine-stderr >&2)'
machine # error: XDG_RUNTIME_DIR not set in the environment.
machine # wine: Unhandled page fault on execute access to 00007F48B4ADBA80 at address 00007F48B4ADBA80 (thread 0060), starting debugger...
```
