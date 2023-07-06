From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: No module named 'gi'
Date: Thu, 06 Jul 2023 01:46:46 +0000
Message-ID: <235345.c1622795314@nixpkgs.nixlore.dev>
In-Reply-To: <235345@nixpkgs.nixlore.dev>
References: <235345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235345#issuecomment-1622795314
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also on 23.05 and dropbox (the actual client) is working fine for me. The only change is that dropbox-cli reports 'Dropbox isn't running!' if I call `dropbox status`, even though I can update files and manually verify the changes have synced. This is my `configuration.nix`:
```
  systemd.user.services.dropbox = {
    description = "Dropbox";
    wantedBy = [ "default.target" ];
    environment = {
      QT_PLUGIN_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtPluginPrefix;
      QML2_IMPORT_PATH = "/run/current-system/sw/" + pkgs.qt5.qtbase.qtQmlPrefix;
    };
    serviceConfig = {
      ExecStart = "${lib.getBin pkgs.dropbox}/bin/dropbox";
      ExecReload = "${lib.getBin pkgs.coreutils}/bin/kill -HUP $MAINPID";
      KillMode = "control-group";
      Restart = "on-failure";
      PrivateTmp = true;
      ProtectSystem = "full";
      Nice = 10;
    };
  };
```
```
❯❯❯ dropbox version
Dropbox daemon version: 178.3.4678
Dropbox command-line interface version: 2020.03.04
```
```
❯❯❯ systemctl --user status dropbox.service
● dropbox.service - Dropbox
     Loaded: loaded (/etc/systemd/user/dropbox.service; enabled; preset: enabled)
     Active: active (running) since Wed 2023-07-05 21:55:54 EDT; 4min 48s ago
   Main PID: 2170 (bwrap)
      Tasks: 86 (limit: 9367)
     Memory: 398.3M
        CPU: 10.286s
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/dropbox.service
             ├─2170 /nix/store/hdmv0c9wdjp088y5yyy2mfgbysc7y8h3-bubblewrap-0.8.0/bin/bwrap --dev-bind /dev /dev --proc /proc --chdir /home/me --unshare-user --unshare-ipc --unshare-pid --unshare-uts --unshare-cg>
             ├─2192 /nix/store/hdmv0c9wdjp088y5yyy2mfgbysc7y8h3-bubblewrap-0.8.0/bin/bwrap --dev-bind /dev /dev --proc /proc --chdir /home/me --unshare-user --unshare-ipc --unshare-pid --unshare-uts --unshare-cg>
             └─2195 /home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/dropbox

Jul 05 21:55:54 my-device systemd[2161]: Started Dropbox.
Jul 05 21:55:55 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/cryptography.hazmat.bindings._openssl.abi3.so'
Jul 05 21:55:55 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/cryptography.hazmat.bindings._padding.abi3.so'
Jul 05 21:55:55 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/apex._apex.abi3.so'
Jul 05 21:55:55 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/psutil._psutil_linux.cpython-38-x86_64-linux-gnu.so'
Jul 05 21:55:55 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/psutil._psutil_posix.cpython-38-x86_64-linux-gnu.so'
Jul 05 21:55:56 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/tornado.speedups.cpython-38-x86_64-linux-gnu.so'
Jul 05 21:55:58 my-device dropbox[2195]: dropbox: load fq extension '/home/me/.dropbox-dist/dropbox-lnx.x86_64-178.3.4678/wrapt._wrappers.cpython-38-x86_64-linux-gnu.so'
```
