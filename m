From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Sun, 06 Jun 2021 16:52:49 +0000
Message-ID: <106862.c855428230@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-855428230
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this issue, here's how the failure looks like when the NixOS Matrix's `element` config uses ACME to update TLS certs when `services.bind.enable = true;` is newly enabled:

```
starting the following units: bind.service, network-setup.service
A dependency job for acme-finished-element.nh2.me.target failed. See 'journalctl -xe' for details.
A dependency job for acme-account-69ee2edeb33d810e73af.target failed. See 'journalctl -xe' for details.
A dependency job for acme-finished-webmail.nh2.me.target failed. See 'journalctl -xe' for details.
A dependency job for acme-finished-mail.nh2.me.target failed. See 'journalctl -xe' for details.
A dependency job for acme-finished-nh2.me.target failed. See 'journalctl -xe' for details.
warning: the following units failed: acme-element.nh2.me.service

● acme-element.nh2.me.service - Renew ACME certificate for element.nh2.me
     Loaded: loaded (/nix/store/jrwccfdkx7ci0q652vskbhnm9ks435fv-unit-acme-element.nh2.me.service/acme-element.nh2.me.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2021-06-06 18:46:54 CEST; 206ms ago
TriggeredBy: ● acme-element.nh2.me.timer
    Process: 27968 ExecStart=/nix/store/cqq25wmmsadr63xhl5hhswpa4xm95ymc-unit-script-acme-element.nh2.me-start/bin/acme-element.nh2.me-start (code=exited, status=1/FAILURE)
   Main PID: 27968 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 53ms

Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27968]: + echo ffffffffffffffffffff
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27972]: ++ ls -1 accounts
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27968]: + '[' -e certificates/element.nh2.me.key -a -e certificates/element.nh2.me.crt -a -n acme-v02.api.letsencrypt.org ']'
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27968]: + '[' -e certificates/domainhash.txt ']'
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27968]: + cmp -s domainhash.txt certificates/domainhash.txt
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27968]: + lego --accept-tos --path . -d element.nh2.me --email mail@nh2.me --key-type ec256 --http --http.webroot /var/lib/acme/acme-challenge renew --reuse-key --days 30
Jun 06 18:46:54 nh2me acme-element.nh2.me-start[27976]: 2021/06/06 18:46:54 Could not create client: get directory at 'https://acme-v02.api.letsencrypt.org/directory': Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: no such host
Jun 06 18:46:54 nh2me systemd[1]: acme-element.nh2.me.service: Main process exited, code=exited, status=1/FAILURE
Jun 06 18:46:54 nh2me systemd[1]: acme-element.nh2.me.service: Failed with result 'exit-code'.
Jun 06 18:46:54 nh2me systemd[1]: Failed to start Renew ACME certificate for element.nh2.me.
warning: error(s) occurred while switching to the new configuration
```

The system recovers shortly after when the systemd `.timer` fires again to renew the cert, but it should really work the first time.
