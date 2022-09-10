From: "douglastofoli" <douglastofoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Sat, 10 Sep 2022 15:14:33 +0000
Message-ID: <139728.c1242750460@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1242750460
X-GitHub-Login: douglastofoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote an overlay to pass by the error 403 of url down and I get it installed. But doesn't open yet
```
(self: super: {
  insync-v3 = super.insync-v3.overrideAttrs (_: {
    version = "3.7.11.50381";

    src = builtins.fetchurl {
      url = "https://cdn.insynchq.com/builds/linux/insync_3.7.11.50381-focal_amd64.deb";
      sha256 = "14vm7nck0rnnxz6mpzx2cclycbyj1s4rc3rwwjk4yx8m1y6i91jv";
    };
  });  
})
```
The error:
```
$ insync start --no-daemon
Traceback (most recent call last):
File "insynclinux/gui/insync.py", line 19, in <module>
File "site-packages/click/core.py", line 1130, in __call__
File "site-packages/click/core.py", line 1055, in main
File "site-packages/click/core.py", line 1657, in invoke
File "site-packages/click/core.py", line 1404, in invoke
File "site-packages/click/core.py", line 760, in invoke
File "insynclinux/gui/cli.py", line 92, in start
File "/usr/local/lib/python3.7/site-packages/PyInstaller/loader/pyimod03_importers.py", line 627, in exec_module
File "idesklinux/app.py", line 12, in <module>
File "/usr/local/lib/python3.7/site-packages/PyInstaller/loader/pyimod03_importers.py", line 627, in exec_module
File "idesklinux/platui_impl.py", line 7, in <module>
ImportError: /nix/store/3kcpi6dn0n3klz959dnmyqs0wns2k2bh-insync-3.7.11.50381/lib/insync/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/dmj5kndgbkr2p159wsjw15551da5r70p-qtbase-5.15.5/lib/libQt5Widgets.so.5)
[154610] Failed to execute script insync
```
`nix-shell -p nix-info --run "nix-info -m"`
```
- system: `"x86_64-linux"`
- host os: `Linux 5.19.3, NixOS, 22.11 (Raccoon), 22.11.20220825.f3d0897`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.10.3`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
