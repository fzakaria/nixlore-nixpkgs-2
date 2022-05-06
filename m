From: "jeschmidt" <jeschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radicale missing pytz dependency
Date: Fri, 06 May 2022 17:19:51 +0000
Message-ID: <171838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171838
X-GitHub-Login: jeschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upgraded from radicale 1.x branch to 3.x and when importing/using my existing .ics calendar (after converting/porting to the multifile format), I get many errors from radicale:

```
May 06 09:47:30 nixos-1 radicale[20370]: [2022-05-06 09:47:30 -0700] [20370/Thread-89] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:31 nixos-1 radicale[20370]: [2022-05-06 09:47:31 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:35 nixos-1 radicale[20370]: [2022-05-06 09:47:35 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
May 06 09:47:35 nixos-1 radicale[20370]: [2022-05-06 09:47:35 -0700] [20370/Thread-92] [ERROR] No module named 'pytz'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable radicale 3.x as a system service through configuration.nix
2. Import existing ical calendar items
3. Connect a client to the radicale server
4. Observe errors in log through journalctl

### Expected behavior
Not expecting errors to occur in log.

### Screenshots
Log snippet as above.

### Additional context

```
  services.radicale = {
    enable = true;
    package = pkgs.radicale;
    settings = {
      server.hosts = [ "0.0.0.0:5232" ];
      auth = {
        type = "htpasswd";
        htpasswd_filename = "${radicale_htpasswd_file}";
        htpasswd_encryption = "plain";
      };
    };
  };
```

Also see: https://github.com/Kozea/Radicale/issues/816

### Notify maintainers
@dotlambda I think? Maybe also @erictapen ?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev
copying path '/nix/store/xsgq8c5pg6lpjils5qvg67crrv6sy247-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixos-22.05pre356435.7f9b6e2babf"`
 - channels(jschmidt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171838
