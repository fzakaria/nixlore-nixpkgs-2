From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme-selfsigned-ca.service fails
Date: Thu, 25 Nov 2021 11:08:44 +0000
Message-ID: <147348.c979101255@nixpkgs.nixlore.dev>
In-Reply-To: <147348@nixpkgs.nixlore.dev>
References: <147348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147348#issuecomment-979101255
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, that's not it. The conditionPathExists would only block it from running and produces this status:
```
○ acme-selfsigned-ca.service - Generate self-signed certificate authority
     Loaded: loaded (/etc/systemd/system/acme-selfsigned-ca.service; linked;>
     Active: inactive (dead)
  Condition: start condition failed at Wed 2021-11-24 20:40:30 GMT; 14h ago
             └─ ConditionPathExists=!/var/lib/acme/.minica/key.pem was not met
```

The real question here is why it's in condition start-limit-hit. I just created a loop on my own system to restart it 100 times in a loop and it dis not happen, as expected. I'm on systemd 249.4 (slightly behind?) and I would hedge a guess this is an upstream issue at the moment. That or you have a globally configured start limit? I'm still skeptical start limit takes precedence over start condition failed

As a test can you try this (typing on mobile please autocorrect typos 😉 )
```
systemctl reset-failed acme-selfsigned-ca
for i in {1..50}; do systemctl start acme-selfsigned-ca; done
systemctl status acme-selfsigned-ca
```
