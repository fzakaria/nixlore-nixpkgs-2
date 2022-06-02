From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitea: Unbale to start service due to "permission denied"
Date: Thu, 02 Jun 2022 17:05:06 +0000
Message-ID: <175967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175967
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I setup the server quite a while ago. I recognized that the service is not running. As I normally do auto update I saw that the process failed as the configuration changed. After rebuild + switch the service fails to start:
```
Jun 02 18:55:34 nixos systemd[1]: Starting gitea...
Jun 02 18:55:34 nixos gitea-pre-start[85107]: 2022/06/02 18:55:34 ...s/setting/setting.go:1194:CreateOrAppendToCustomConf() [I] Settings saved to: "/var/lib/gitea/custom/conf/app.ini"
Jun 02 18:55:34 nixos gitea-pre-start[85107]: 2022/06/02 18:55:34 ...s/setting/setting.go:1201:CreateOrAppendToCustomConf() [F] error saving to custom config: open /var/lib/gitea/custom/conf/app.ini: permission denied
Jun 02 18:55:34 nixos systemd[1]: gitea.service: Control process exited, code=exited, status=1/FAILURE
Jun 02 18:55:34 nixos systemd[1]: gitea.service: Failed with result 'exit-code'.
Jun 02 18:55:34 nixos systemd[1]: Failed to start gitea.
```


### Steps To Reproduce
Steps to reproduce the behavior:
```
  services.gitea = {
    enable = true;
    disableRegistration = true;
    ssh.clonePort = 2022;
    rootUrl = "https://git.domain.com";
    settings = {
       "server" = {
         START_SSH_SERVER = true;
         LFS_START_SERVER = true;
       };
    };
  };
```

### Expected behavior
Service be able to start.

### Additional Context
https://github.com/go-gitea/gitea/blob/v1.16.8/modules/setting/setting.go#L1194-L1196
I tried to
1) chmod +w /var/lib/gitea/custom/conf/app.ini -> still fails and permissions are somehow adjusted
2) delete /var/lib/gitea/custom/conf/app.ini -> file is created, startup still fails

### Notify maintainers
@srhb @Ma27 @disassembler @kolaente @techknowlogick 

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-109-generic, NixOS, 22.11 (Raccoon), 22.11pre381914.f1c167688a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175967
