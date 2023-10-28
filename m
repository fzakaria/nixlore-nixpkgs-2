From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable ldns
Date: Sat, 28 Oct 2023 05:53:24 +0000
Message-ID: <259459.c1783713816@nixpkgs.nixlore.dev>
In-Reply-To: <259459@nixpkgs.nixlore.dev>
References: <259459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259459#issuecomment-1783713816
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a keen user of SSHFP records, so I can see the value in this. As an alternative, I set up SSHFP on my own machine by using a DNSSEC-validating stub resolvers.

DNSSEC-validating stubs such as systemd-resolved can and do set [`trust-ad` in `/etc/resolv.conf`](https://man7.org/linux/man-pages/man5/resolv.conf.5.html), so that glibc keeps the AD bit for `ssh` to see.

```
services.resolved = {
    enable = true;
    dnssec = "true";
};
```

That enables DNSSEC-validation across your system, including SSHFP. Setting `programs.ssh.extraConfig = "VerifyHostKeyDNS yes";` is required either way.

Moving DNSSEC-validation into each program that uses it won't scale well, but maybe a special case for SSH with SSHFP is a good tradeoff?
