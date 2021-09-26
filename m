From: "stefanDeveloper" <stefanDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: canon-cups-ufr2 returns 404 when downloading driver
Date: Sun, 26 Sep 2021 18:49:02 +0000
Message-ID: <139559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139559
X-GitHub-Login: stefanDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, I cannot add the printer configuration to my nixos:

```
  services.printing.enable = true;
  services.printing.drivers = with pkgs; [ canon-cups-ufr2 ];
```

The `http://gdlp01.c-wss.com/gds/8/0100007658/08/linux-UFRII-drv-v370-uken-05.tar.gz` returns 404.  I guess this has to be updated here: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/misc/cups/drivers/canon/default.nix#L219 on Line 15.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add printer config with canon-cups-ufr2 to your `configuration.nix`
2. Rebuild nixos

### Expected behavior
Successful rebuild of nixos

### Screenshots
![image](https://user-images.githubusercontent.com/18898803/134820238-2773daa0-3379-4568-bf00-0012ddebe948.png)

### Additional context
```log
building '/nix/store/76409v6mwlcm6263yzjy6a5ivv94n7mi-linux-UFRII-drv-v370-uken-05.tar.gz.drv'...

trying http://gdlp01.c-wss.com/gds/8/0100007658/08/linux-UFRII-drv-v370-uken-05.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0    10    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download linux-UFRII-drv-v370-uken-05.tar.gz from any mirror
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.67, NixOS, 21.05pre294818.2091b116423 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(stefan): `""`
 - channels(root): `"nixos-21.05.3339.056a3c1fae3, nixos-hardware, nixpkgs-21.05pre294818.2091b116423"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: -
# a list of nixos modules affected by the problem
module: canon-cups-ufr2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139559
