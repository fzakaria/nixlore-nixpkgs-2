From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Mon, 30 Dec 2024 05:33:21 +0000
Message-ID: <94011.c2565042972@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-2565042972
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was configuring postfix today and I was wondering why a default install wasn't working as expected.

The [postfix docs](https://www.postfix.org/postconf.5.html#myhostname) expect the hostname to be a FQDN:
> myhostname (default: see "postconf -d" output)
>
> The internet hostname of this mail system. The default is to use the fully-qualified domain name (FQDN) from gethostname(), or to use the non-FQDN result from gethostname() and append ".$[mydomain](https://www.postfix.org/postconf.5.html#mydomain)". $[myhostname](https://www.postfix.org/postconf.5.html#myhostname) is used as a default value for many other configuration parameters.

It also turns out that the `mail` command from `mailutils` also constructs the from address as `user@$(hostname)`. So if the system doesn't have a FQDN set as the hostname, then the from address ends up wrong :/

Instead of searching for which modules use `fqdn`, what if we just changed the code that invokes `hostname XXXX` to `hostname ${networking.fqdnOrHostName}`?

---
FWIW I was able to fix my postfix install by just setting `hostname`:
```
 services.postfix = {
    enable = true;
    hostname = "${config.networking.fqdnOrHostName}";
};
```
I wasn't able to fix `mail` though. That required me to manually change the `hostname` to a FQDN.
