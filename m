From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginxModules.lua is broken.
Date: Sun, 23 Apr 2023 09:42:17 +0000
Message-ID: <227759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227759
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have this in my configuration.nix:
```nix 
  services.nginx = {
    enable = true;
    additionalModules = [ pkgs.nginxModules.lua ];
};
```
gives me this error when trying to use the module:
```
Apr 23 21:09:00 Selene nginx[1314676]:         no file './lib/lua/5.1/loadall.so') in /nix/store/w5b5p6pqjsp3iqvmbnrg1s9v8pjdyx33-nginx.conf>
Apr 23 21:09:00 Selene nginx[1314676]:         no file './resty.so'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './lib/lua/5.1/resty.so'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './lib/lua/5.1/loadall.so'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './resty/core.so'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './lib/lua/5.1/resty/core.so'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './resty/core/init.lua'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './resty/core.lua'
Apr 23 21:09:00 Selene nginx[1314676]:         no file './share/lua/5.1/resty/core.lua'
Apr 23 21:09:00 Selene nginx[1314676]:         no field package.preload['resty.core']
Apr 23 21:09:00 Selene nginx[1314676]: nginx: [alert] failed to load the 'resty.core' module (https://github.com/openresty/lua-resty-core); >
Apr 23 21:09:00 Selene nginx[1314676]: nginx: [alert] detected a LuaJIT version which is not OpenResty's; many optimizations will be disable>
Apr 23 21:09:00 Selene systemd[1]: Started Nginx Web Server.
```
### Additional context
https://github.com/openresty/lua-nginx-module/issues/1633

This mentions a `lua_package_path` directive requirement, but I can't seem to find what variable to use for this.

### Notify maintainers
@thoughtpolice @raskin @fpletz @globin @ajs124

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227759
