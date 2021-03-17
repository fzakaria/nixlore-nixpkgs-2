From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME does not react helpfully upon failure
Date: Wed, 17 Mar 2021 18:31:42 +0000
Message-ID: <116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116652
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my webserver, I had failed acme services like these since quite some time:

```
# systemctl status acme-nextcloud.manuelbaerenz.de.service
● acme-nextcloud.manuelbaerenz.de.service - Renew ACME certificate for nextcloud.manuelbaerenz.de
     Loaded: loaded (/nix/store/g7laham2i950fsrn7iz9h90gxcr4b1ik-unit-acme-nextcloud.manuelbaerenz.de.service/acme-nextcloud.manuelbaerenz.de.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Wed 2021-03-17 18:09:04 UTC; 6s ago
TriggeredBy: ● acme-nextcloud.manuelbaerenz.de.timer
    Process: 11735 ExecStart=/nix/store/knmsshynd5ynwqa6b8hkgvrcpgbhv3kk-unit-script-acme-nextcloud.manuelbaerenz.de-start/bin/acme-nextcloud.manuelbaerenz.de-start (code=exited, status=1/>
   Main PID: 11735 (code=exited, status=1/FAILURE)
         IP: 4.5K in, 1018B out
        CPU: 140ms

Mar 17 18:09:02 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11738]: ++ ls -1 accounts
Mar 17 18:09:02 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11735]: + '[' -e certificates/nextcloud.manuelbaerenz.de.key -a -e certificates/nextcloud.manuelbaerenz.de.crt -a -n acm>
Mar 17 18:09:02 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11735]: + '[' -e certificates/domainhash.txt ']'
Mar 17 18:09:02 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11735]: + cmp -s domainhash.txt certificates/domainhash.txt
Mar 17 18:09:02 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11735]: + lego --accept-tos --path . -d nextcloud.manuelbaerenz.de --email programming@manuelbaerenz.de --key-type ec256>
Mar 17 18:09:04 manuelbaerenz acme-nextcloud.manuelbaerenz.de-start[11740]: 2021/03/17 18:09:04 Account programming@manuelbaerenz.de is not registered. Use 'run' to register a new account.
Mar 17 18:09:04 manuelbaerenz systemd[1]: acme-nextcloud.manuelbaerenz.de.service: Main process exited, code=exited, status=1/FAILURE
Mar 17 18:09:04 manuelbaerenz systemd[1]: acme-nextcloud.manuelbaerenz.de.service: Failed with result 'exit-code'.
Mar 17 18:09:04 manuelbaerenz systemd[1]: Failed to start Renew ACME certificate for nextcloud.manuelbaerenz.de.
Mar 17 18:09:04 manuelbaerenz systemd[1]: acme-nextcloud.manuelbaerenz.de.service: Consumed 140ms CPU time, received 4.5K IP traffic, sent 1018B IP traffic.
```

I inspected `/var/lib/acme/.lego`, and all folders seemed fine. I had successfully used Let's Encrypt in the past, but I believe in the recent move to lego, something broke, or some state got corrupted.

I could fix it by removing the `.lego` folder and doing `systemctl restart acme-nextcloud.manuelbaerenz.de.service`. But I believe it would have been better if the failure of this service would have either:

1. automatically triggered a complete lego run
2. given the user some clearer error message on how to manually trigger a complete run, for example with a separate systemd service executing the run script, that can be called manually.

CC

@aanderse
@andrew-d
@arianvp
@emily
@flokli
@m1cr0man

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.104, NixOS, 21.05pre276379.266dc8c3d05 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre276379.266dc8c3d05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - security.acme
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116652
