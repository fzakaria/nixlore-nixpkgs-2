From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radicale DecSync
Date: Sun, 15 Jun 2025 23:18:03 +0000
Message-ID: <124881.c2974749080@nixpkgs.nixlore.dev>
In-Reply-To: <124881@nixpkgs.nixlore.dev>
References: <124881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124881#issuecomment-2974749080
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use the following home-manager configuration for Radicale with DecSync:
> 
> { config, pkgs, lib, ... }:
> 
> let
>   libdecsync = pkgs.python3Packages.buildPythonPackage rec {
>     pname = "libdecsync";
>     version = "2.2.1";
> 
>     src = pkgs.python3Packages.fetchPypi {
>       inherit pname version;
>       hash = "sha256-Mukjzjumv9VL+A0maU0K/SliWrgeRjAeiEdN5a83G0I=";
>     };
>   };
>   radicale-storage-decsync = pkgs.python3Packages.buildPythonPackage rec {
>     pname = "radicale_storage_decsync";
>     version = "2.1.0";
> 
>     src = pkgs.python3Packages.fetchPypi {
>       inherit pname version;
>       hash = "sha256-X+0MT5o2PjsKxca5EDI+rYyQDmUtbRoELDr6e4YXKCg=";
>     };
> 
>     buildInputs = [ pkgs.radicale ];
>     propagatedBuildInputs = [ libdecsync pkgs.python3Packages.setuptools ];
>   };
>   radicale-decsync = pkgs.radicale.overrideAttrs (old: {
>     propagatedBuildInputs = old.propagatedBuildInputs ++ [ radicale-storage-decsync ];
>   });
>   radicale-config = pkgs.writeText "radicale-config"
>     ''
>       [storage]
>       type = radicale_storage_decsync
>       filesystem_folder = ${config.xdg.dataHome}/radicale
>       decsync_dir = ${config.xdg.dataHome}/decsync
>     '';
> in
>   {
>     systemd.user.services.radicale = {
>       Unit.Description = "Radicale with DecSync";
>       Service = {
>         ExecStart = "${radicale-decsync}/bin/radicale -C ${radicale-config}";
>         Restart = "on-failure";
>       };
>       Install.WantedBy = [ "default.target" ];
>     };
>   }
> 
> It's not perfect, it uses the precompiled `libdecsync` from the python package (this was also an issue in [#127632](https://github.com/NixOS/nixpkgs/pull/127632), but I did not manage to compile it with nix) and it uses `radicale` as `buildInput` for `radicale-storage-decsync` and then overrides the `propagatedBuildInputs` of `radicale`, but I don't know if there is a better way.

It seems that for whatever reason this doesn't work on my `aarch64-linux` machine. Running `${radicale-decsync}/bin/radicale -C ${radicale-config} --logging-level debug --logging-backtrace-on-debug`` fails with
```
[2025-06-15 19:15:06 -0400] [224531] [INFO] Logging of backtrace is disabled in this loglevel
[2025-06-15 19:15:06 -0400] [224531] [DEBUG] Logging of backtrace is enabled by option in this loglevel
[2025-06-15 19:15:06 -0400] [224531] [INFO] Loaded default config
[2025-06-15 19:15:06 -0400] [224531] [INFO] Loaded config file '/nix/store/3pr95hrnfh2saxa2av5rhns7m9aysyf2-radicale-config'
[2025-06-15 19:15:06 -0400] [224531] [INFO] Loaded command line arguments
[2025-06-15 19:15:06 -0400] [224531] [INFO] Starting Radicale (python=3.12.10 radicale=3.5.4 vobject=0.9.9 passlib=1.9.0 defusedxml=0.8.0rc2 bcrypt=4.3.0 argon2-cffi=n/a pika=1.3.2 ldap=n/a ldap3=2.9.1 pam=n/a)
[2025-06-15 19:15:06 -0400] [224531] [WARNING] All user authentication is blocked by: '[auth] type=denyall'
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth type is 'radicale.auth.denyall'
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.strip_domain: False
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.lc_username: False
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.uc_username: False
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.urldecode_username: False
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.delay: 1.000000
[2025-06-15 19:15:06 -0400] [224531] [INFO] auth.cache_logins: False
[2025-06-15 19:15:06 -0400] [224531] [DEBUG] storage cache version: "b'radicale=3.3.1;vobject=0.9.9;'"
[2025-06-15 19:15:06 -0400] [224531] [CRITICAL] An exception occurred during server startup: Failed to load storage module 'radicale_storage_decsync': libcrypt.so.1: cannot open shared object file: No such file or directory
```

Is anybody still using this almost three years later? As far as I can tell there is still no good alternative to DecSync for peer-to-peer contacts and calendar syncing.
