From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME needs to check revocation for unexpired certificates.
Date: Sat, 10 Jul 2021 13:15:11 +0000
Message-ID: <129838.c877636240@nixpkgs.nixlore.dev>
In-Reply-To: <129838@nixpkgs.nixlore.dev>
References: <129838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129838#issuecomment-877636240
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, we don't want to be implementing API calls to CAs ourselves in the acme renew service script. It is complicated enough as is, and finding ways to solve issues like these without regressing continues to be a difficult task. At some point, we should probably start opening PRs to lego to get features we need implemented (Something I'm considering doing myself, at least).

For now, we can probably leave checking OCSP to lego (this would explain why it even needs an internet connection when certs are not expired), but we would still need to manually check before hand if the internet connection is working _and_ the cert is not expired. Relying on systemd service ordering is not sufficient as explained in https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-617936402 Here's a little truth table I've come up with:

Internet | Cert Expired | Run lego | Triggers failure
------------ | ------------- | ------------- | -------------
No | No | No | No
Yes | No | Yes | No
No | Yes | Yes | Yes
Yes | Yes | Yes | No

As you can see, there's only one scenario here where we want to fail the service. We should continue to ignore OCSP if there is no active internet connection to avoid rebuild bugs as @roberth explained. However if the cert is expired we should run lego anyway so that users are informed of the issue.
