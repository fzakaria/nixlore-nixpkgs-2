From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 22 Feb 2021 19:24:42 +0000
Message-ID: <112322.c783614150@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-783614150
X-GitHub-Login: tashian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Church- @mohe2015 

A couple notes on this:
* I developed [a renewal method for X.509 certificates that uses systemd timers](https://smallstep.com/docs/step-ca/certificate-authority-server-production#renewal-using-systemd-timers), and it could be straightforward to adapt this approach to SSH host certificate renewal.
* SSH CA support requires the CA keys to be generated (`--ssh` passed to `step ca init`), and provisioners that can get certs to users and/or hosts. The cloud instance identity provisioners are for host enrollment, the `SSHPOP` provisioner handles host cert renewal (trade the old cert in for a new one), and the OIDC provisioner is for user certificates. The tutorial shows how to set up both user and host CAs and certs for a complete solution, but it's easy to separate these out if you only want one or the other.
