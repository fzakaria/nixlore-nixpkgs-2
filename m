From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme-selfsigned-ca.service fails
Date: Thu, 25 Nov 2021 10:37:24 +0000
Message-ID: <147348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147348
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The sytemd service `acme-selfsigned-ca.service` created by `services.nginx.virtualHosts.<name>.enableACME` failes even though certificates for the configured virtual hosts are correctly retrieved from Lets encrypt.

I have been trying to figure out what is causing the problem but the logs are not very helpful:
```
root@porree:~/ > systemctl status acme-selfsigned-ca.service
× acme-selfsigned-ca.service - Generate self-signed certificate authority
     Loaded: loaded (/etc/systemd/system/acme-selfsigned-ca.service; linked; vendor preset: enabled)
     Active: failed (Result: start-limit-hit) since Wed 2021-11-24 15:16:21 CET; 20h ago
  Condition: start condition failed at Thu 2021-11-25 06:26:19 CET; 5h 0min ago
             └─ ConditionPathExists=!/var/lib/acme/.minica/key.pem was not met
    Process: 28079 ExecStart=/nix/store/dfr0wc8dpnds6zlrvgn5j98aj6rafd6a-unit-script-acme-selfsigned-ca-start/bin/acme-selfsigned-ca-start (code=exited, status=0/SUCCESS)
   Main PID: 28079 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 238ms

Nov 24 15:18:58 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 24 15:19:07 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 24 15:19:07 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 24 15:19:07 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 24 15:19:14 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 24 15:22:28 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 25 00:13:17 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
```
```
journalctl -eu acme-selfsigned-ca.service
Nov 24 15:18:58 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 24 15:18:58 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 24 15:18:58 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 24 15:18:58 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 24 15:19:07 porree systemd[1]: acme-selfsigned-ca.service: Start request repeated too quickly.
Nov 24 15:19:07 porree systemd[1]: acme-selfsigned-ca.service: Failed with result 'start-limit-hit'.
Nov 24 15:19:07 porree systemd[1]: Failed to start Generate self-signed certificate authority.
Nov 24 15:19:14 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 24 15:22:28 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 25 00:13:17 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 25 00:35:37 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 25 03:03:28 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
Nov 25 06:26:19 porree systemd[1]: Condition check resulted in Generate self-signed certificate authority being skipped.
```
Let me know what additional information I can provide to find the cause of this.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable a nginx virtual host with `services.nginx.virtualHosts.<name>.enableACME = true`

### Expected behavior
Service not failing

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@aanderse       @andrew-d       @arianvp      @emily      @flokli      @m1cr0man

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/wkavyf1xaqkpw8f74wig2h18f3mlr862-source````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - acme
# a list of nixos modules affected by the problem
module:
  - acme
  - nginx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147348
