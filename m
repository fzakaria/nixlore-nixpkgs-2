From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Localtime service is failing
Date: Wed, 15 Jun 2022 19:28:06 +0000
Message-ID: <177792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177792
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `localtime` service is failing. The following error occurs:

```
× localtime.service - Timezone Updater Daemon
     Loaded: loaded (/etc/systemd/system/localtime.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/62cfy398ilqygqajmisdf6ghd3vxblpg-system-units/localtime.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Wed 2022-06-15 21:17:55 CEST; 11s ago
    Process: 836 ExecStart=/nix/store/svyansnfn14a2qlnaixawj2pk03m12l6-localtime-unstable-2022-02-20/bin/localtimed (code=exited, status=1/FAILURE)
   Main PID: 836 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 41ms

Jun 15 21:17:55 schwarzbaer systemd[1]: Started Timezone Updater Daemon.
Jun 15 21:17:55 schwarzbaer localtimed[836]: 2022/06/15 21:17:55 Failed to initialize GeoClue2 Client: The name org.freedesktop.GeoClue2 was not provided by any .service files
Jun 15 21:17:55 schwarzbaer systemd[1]: localtime.service: Main process exited, code=exited, status=1/FAILURE
Jun 15 21:17:55 schwarzbaer systemd[1]: localtime.service: Failed with result 'exit-code'.
```

Recently, the `localtime` service was renamed: https://github.com/NixOS/nixpkgs/pull/175831, and the issue reported here was already partly discussed there. However, at that time I thought other configuration options were messing with the service. This is not the case. I removed all configuration options related to `localtime`, `geoclue`, or `redshift`, and still `localtime` is not working as reported above.

### Steps To Reproduce
Steps to reproduce the behavior:
- Use `services.localtimed.enable = true;`.

### Expected behavior
The service works.

### Notify maintainers
@lovesegfault

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.46, NixOS, 22.11 (Raccoon), 22.11.20220614.d8916ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/store/k0hfilw2iqhygs6ad35k5zw9wwr3xkjp-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177792
