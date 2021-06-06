From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Sun, 06 Jun 2021 16:54:33 +0000
Message-ID: <106862.c855428464@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-855428464
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This works because all cert renewals already depend on `acme-fixperms.service`

@m1cr0man Is that still the case? I just got this problem and see:

```
# systemctl status acme-fixperms
● acme-fixperms.service - Fix owner and group of all ACME certificates
     Loaded: loaded (/nix/store/qsr142pp87mxjprx8xh767dlz6c36di5-unit-acme-fixperms.service/acme-fixperms.service; linked; vendor preset: enabled)
     Active: active (exited) since Thu 2021-05-20 04:41:58 CEST; 2 weeks 3 days ago
```

`2 weeks 3 days ago`.

So `acme-fixperms.service` doesn't seem to be a dependency of this activation.
