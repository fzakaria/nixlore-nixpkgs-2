From: "artefaritaKuniklo" <artefaritaKuniklo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxychains not finding the correct config
Date: Thu, 22 Sep 2022 14:30:42 +0000
Message-ID: <136093.c1255112661@nixpkgs.nixlore.dev>
In-Reply-To: <136093@nixpkgs.nixlore.dev>
References: <136093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136093#issuecomment-1255112661
X-GitHub-Login: artefaritaKuniklo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
same
## Steps To Reproduce
1. ```configuration.nix```
```
# ...
    programs.proxychains = {
      enable = true;
      quietMode = true;
      proxies = {
        local = {
          enable = true;
          type = "socks5";
          host = "127.0.0.1";
          port = 1080;
        };
      };
    };
# ...
```
2. ```nixos-rebuild switch```
3. ```proxychains4 curl www.google.com```
## Expected behavior
proxy using socks5://127.0.0.1:1080 which is my option
## Actual
1. output
```
[proxychains] config file found: /nix/store/10202ff393jbk6200nqgny0plxsj5hr7-proxychains-4.4.0/etc/proxychains.conf
[proxychains] preloading /nix/store/10202ff393jbk6200nqgny0plxsj5hr7-proxychains-4.4.0/lib/libproxychains4.so
[proxychains] DLL init
[proxychains] Strict chain  ...  127.0.0.1:9050  ...  timeout
curl: (7) Couldn't connect to server
```
2. check the config
```
$ cat /etc/proxychains.conf

strict_chain

proxy_dns

remote_dns_subnet 224
tcp_read_time_out 15000
tcp_connect_time_out 8000
localnet 127.0.0.0/255.0.0.0
[ProxyList]
socks5 127.0.0.1 1080
```
seems okay

3. check the source of /etc/proxychains.conf
```
/etc/static/proxychains.conf -> /nix/store/875cmcgsrqxb21xdd4zi0y0y350k9544-etc-proxychains.conf
```
so you see the hash of proxychians default config differs from that of nix-generated config, and proxychains use the default config which makes the programs.proxychians.proxies option useless
## Metadata
```
λ ~/ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11.20220915.823e2c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(kuniklo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers
@sorki @viric @peti @fabaff @womfoo @Fuuzetsu @siraben
