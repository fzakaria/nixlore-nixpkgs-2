From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 23 Feb 2021 17:40:48 +0000
Message-ID: <112322.c784378785@nixpkgs.nixlore.dev>
In-Reply-To: <112322@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#issuecomment-784378785
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Church- to answer your question about multiple profiles, sort of yes! You can use `STEPPATH` to set the location of the `step` config folder, which defaults to `$HOME/.step`. The caveat is, our SSH configuration shim doesn't handle multiple profiles well, so if you want to use `step ssh config` to enable for seamless SSO, you will need to change each included SSH config file to add the relevant `STEPPATH`. For example:
> 
> ```
> Match exec "bash -c 'STEPPATH=$HOME/.step-homelab step ssh check-host %h'"
>         UserKnownHostsFile "/Users/carl/.step/ssh/known_hosts"
>         ProxyCommand bash -c 'STEPPATH=$HOME/.step-homelab step ssh proxycommand --provisioner "okta" %r %h %p'
> ```
> 
> I've opened [an issue about this here](https://github.com/smallstep/certificates/issues/492).

Awesome thanks!

> @Church- @mohe2015
> 
> A couple notes on this:
> 
>     * I developed [a renewal method for X.509 certificates that uses systemd timers](https://smallstep.com/docs/step-ca/certificate-authority-server-production#renewal-using-systemd-timers), and it could be straightforward to adapt this approach to SSH host certificate renewal.
> 
>     * SSH CA support requires the CA keys to be generated (`--ssh` passed to `step ca init`), and provisioners that can get certs to users and/or hosts. The cloud instance identity provisioners are for host enrollment, the `SSHPOP` provisioner handles host cert renewal (trade the old cert in for a new one), and the OIDC provisioner is for user certificates. The tutorial shows how to set up both user and host CAs and certs for a complete solution, but it's easy to separate these out if you only want one or the other.

Ah so this is nifty and was around the thinking I was aware of.

@mohe2015 Would we be open to a follow on commit to this module later on adding this as a sub service?
Would be fairly simplistic I think.
