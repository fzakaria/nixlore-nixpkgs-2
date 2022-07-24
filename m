From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lighttpd is missing the directory listing mod
Date: Sun, 24 Jul 2022 06:21:14 +0000
Message-ID: <182663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182663
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

lighttpd is missing the [directory listing mod](https://doc.lighttpd.net/lighttpd2/mod_dirlist.html)

### Steps To Reproduce

Config:

```
services.lighttpd.enable = true;
services.lighttpd.modsEnabled = [ "mod_dirlist" ];
```

```
andy@arksm ~> sudo nixos-rebuild switch
building Nix...
building the system configuration...
error:
       Failed assertions:
       - One (or more) modules in services.lighttpd.enableModules are
       unrecognized.

       Known modules: mod_rewrite mod_redirect mod_alias mod_access mod_auth mod_status mod_simple_vhost mod_evhost mod_userdir mod_secdownload mod_fastcgi mod_proxy mod_cgi mod_ssi mod_compress mod_usertrack mod_expire mod_rrdtool mod_accesslog mod_authn_dbi mod_authn_file mod_authn_gssapi mod_authn_ldap mod_authn_mysql mod_authn_pam mod_authn_sasl mod_cml mod_deflate mod_evasive mod_extforward mod_flv_streaming mod_geoip mod_magnet mod_mysql_vhost mod_openssl mod_scgi mod_setenv mod_trigger_b4_dl mod_uploadprogress mod_vhostdb mod_webdav mod_wstunnel

       services.lighttpd.enableModules: mod_dirlist mod_accesslog
(use '--show-trace' to show detailed location information)
```

### Expected behavior

I expected lighttpd to be enabled and for the directory listing mod to be enabled which makes file system directories be listed when accessing the httpd web page.

### Notify maintainers

@bjornfor @brecht

### Metadata

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

sorry I am reporting this on a different computer than the affected one

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182663
