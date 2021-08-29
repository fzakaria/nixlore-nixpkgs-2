From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proxychains not finding the correct config
Date: Sun, 29 Aug 2021 10:31:15 +0000
Message-ID: <136093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136093
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Instead of reading config file `/etc/static/proxychains.conf` generated with `programs.proxychains`, proxychains reads config from the program's store path.

### Steps To Reproduce

1. Edit `configuration.nix`

   ```nix
   programs.proxychains = {
     enable = true;
     proxies = {
       myproxy = {
         enable = true;
         type = "http";
         host = "192.168.101.2";
         port = 10808;
       };
     };
   };
   ```
2. Run `nixos-rebuild switch`
3. Run `proxychains4 curl https://nixos.org` and check its output

   ```console
   [chuang@nixos:~]$ proxychains4 curl https://nixos.org
   [proxychains] config file found: /nix/store/pz9izfrayk2hymgygmqzwdgh481fz4pc-proxychains-4.4.0/etc/proxychains.conf
   [proxychains] preloading /nix/store/pz9izfrayk2hymgygmqzwdgh481fz4pc-proxychains-4.4.0/lib/libproxychains4.so
   [proxychains] DLL init
   [proxychains] Strict chain  ...  127.0.0.1:9050  ...  timeout
   curl: (7) Couldn't connect to server
   ```
   Here proxychains uses `127.0.0.1:9050` (from the default config) as proxy.

### Expected behavior

proxychains reads config from `/etc/static/proxychains.conf`, and uses `192.168.101.2:10808` as proxy.

### Notify maintainers

@sorki @viric @peti @fabaff @womfoo @Fuuzetsu @siraben

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[chuang@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev
copying path '/nix/store/wv1mbc34jaws00lyhgqr6aix5ql0c1r6-bash-interactive-4.4-p23-dev' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos"`
 - channels(chuang): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgs.proxychains
# a list of nixos modules affected by the problem
module:
- programs.proxychains
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136093
