From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Mon, 18 Jan 2021 18:06:37 +0000
Message-ID: <101445.c762400551@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-762400551
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man My server with multiple certs, the one where all the acme services seemed to resolve themselves, started failing again.  Nothing on this server changed.

```
Jan 17 12:53:50 kilgrave systemd[1]: Starting Renew ACME certificate for redacted...
Jan 17 12:53:51 kilgrave acme-redacted-start[6257]: 2021/01/17 12:53:51 [INFO] [redacted] acme: Trying renewal with 587 hours remaining
Jan 17 12:53:51 kilgrave acme-redacted-start[6257]: 2021/01/17 12:53:51 [INFO] [redacted] acme: Obtaining bundled SAN certificate
Jan 17 12:53:51 kilgrave acme-redacted-start[6257]: 2021/01/17 12:53:51 acme: error: 400 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: JWS verification error, url:
Jan 17 12:53:51 kilgrave systemd[1]: acme-redacted.service: Main process exited, code=exited, status=1/FAILURE
Jan 17 12:53:51 kilgrave systemd[1]: acme-redacted.service: Failed with result 'exit-code'.
```

So I decided to archive the `/var/lib/acme` directory and start from zero.  When running one of the renewal services I get the following error:

```
Jan 18 17:53:18 kilgrave systemd[1]: Starting Renew ACME certificate for redacted...
Jan 18 17:53:18 kilgrave systemd[8245]: acme-redacted.service: Failed to set up mount namespacing: /run/systemd/unit-root/tmp/accounts: No such file or directory
Jan 18 17:53:18 kilgrave systemd[8245]: acme-redacted.service: Failed at step NAMESPACE spawning /nix/store/3z83bfgnaqxvvsw35k7ypn02rr1j875j-unit-script-acme-redacted-start/bin/acme-redacted-start: No such file or directory
Jan 18 17:53:18 kilgrave systemd[1]: acme-redacted.service: Main process exited, code=exited, status=226/NAMESPACE
Jan 18 17:53:18 kilgrave systemd[1]: acme-redacted.service: Failed with result 'exit-code'.
Jan 18 17:53:18 kilgrave systemd[1]: Failed to start Renew ACME certificate for redacted.
```

I've started receiving Let's Encrypt emails stating that some of my certs are about to expire.  At this point *all* of my servers are failing to renew *all* certifications because of acme service errors.

At this point I don't know what to do and I'm only a few days away from a production outage due to expired certs.

Please advise.
