From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matomo: matomo-archive-processing is executed with wrong URL parameter
Date: Fri, 24 Dec 2021 09:41:19 +0000
Message-ID: <151992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151992
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When setting services.matomo.nginx.serverName to a none defualt value, the matomo-archive-processing script is called with the wrong hostname. Rather than using the configured one, it uses the hostname of the server running on
```
        ExecStart = "${cfg.package}/bin/matomo-console core:archive --url=https://${cfg.hostname}";
```
Causing the job to fail:
```
Dec 24 10:20:59 myhost matomo-console[1077119]: ERROR [2021-12-24 09:20:59] 1077119  Uncaught exception: /nix/store/di9ys9x16jjmp8r6j2dj7jd6y5g7b1n7-matomo-4.5.0/share/core/CronArchive.php(599): 6 total error
s during this script execution, please investigate and try and fix these errors. [Query
: , CLI mode: 1]
Dec 24 10:20:59 myhost matomo-console[1077119]: ERROR [2021-12-24 09:20:59] 1077119  6 total errors during this script execution, please investigate and try and fix these errors.
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=year&date=2021-01-01&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=year&date=2021-01-01&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=month&date=2021-12-01&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=month&date=2021-12-01&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=week&date=2021-12-20&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=week&date=2021-12-20&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-22&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-22&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-23&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-23&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''
Dec 24 10:20:59 myhost matomo-console[1077119]: INFO [2021-12-24 09:20:59] 1077119  Error: Error unserializing the following response from ?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-24&format=json&trigger=archivephp: 'Got invalid response from API request: https://matomo.myhost.example.com?module=API&method=CoreAdminHome.archiveReports&idSite=1&period=day&date=2021-12-24&format=json&trigger=archivephp&. Response was 'curl_exec: Could not resolve host: matomo.myhost.example.com. Hostname requested was: matomo.myhost.example.com''

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set services.matomo.nginx.serverName to something != hostname
2. Run the archive-script

### Expected behavior
My expectation was, that the script is called with the actually configured domain.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.33 MiB download, 1.94 MiB unpacked):
  /nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev
  /nix/store/amf7f532y7hn75wm96qfs19b23vi4yrx-bash-interactive-4.4-p23-doc
  /nix/store/cxfgrmc14hd8dji8dhbbzrbyrdkdai91-stdenv-linux
copying path '/nix/store/amf7f532y7hn75wm96qfs19b23vi4yrx-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/cxfgrmc14hd8dji8dhbbzrbyrdkdai91-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.1699.d16532b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151992
