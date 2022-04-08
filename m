From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option `hardware.raid.HPSmartArray.enable` not working, caused broken file download link
Date: Fri, 08 Apr 2022 09:07:52 +0000
Message-ID: <167839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167839
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Setting `hardware.raid.HPSmartArray.enable=true;`  fails.

### Steps To Reproduce
Steps to reproduce the behavior:
1. set  `hardware.raid.HPSmartArray.enable=true;`
2. sudo nixos-rebuild boot

### Expected behavior
A clear and concise description of what you expected to happen.
`nixos-rebuild boot` should run successfully.

### Screenshots
If applicable, add screenshots to help explain your problem.
Error message is given:
```
trying https://downloads.linux.hpe.com/SDR/downloads/MCP/Ubuntu/pool/non-free/hpssacli-2.40-13.0_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0
curl: (35) OpenSSL SSL_connect: Connection reset by peer in connection to downloads.linux.hpe.com:443 
error: cannot download hpssacli-2.40-13.0_amd64.deb from any mirror
error: builder for '/nix/store/wnxqjbd933ril75rd9csrz0112j04qkz-hpssacli-2.40-13.0_amd64.deb.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/xbl5ysnbh8qbvcv5djq4nyzsb5p7x31h-hpssacli-2.40-13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mk4sj2g8i9jh5478vzybrwlmi047gq94-system-path.drv' failed to build
```
### Additional context
Add any other context about the problem here.

Trying to `wget` or `curl` the hpssacli-2.40-13.0_amd64.deb will also fail.
Accessing the above link directly in a browser also fails.

Potential reason that `China's Gread Firewall is blocking the link` can be excluded, for I cannot access above link from a machine outside China.

Following link is accessible:
[http://apt.netangels.net/pool/main/h/hpssacli/hpssacli-2.40-13.0_amd64.deb](http://apt.netangels.net/pool/main/h/hpssacli/hpssacli-2.40-13.0_amd64.deb)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
  /nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev
copying path '/nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05pre367572.b6966d911da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre367572.b6966d911da"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167839
