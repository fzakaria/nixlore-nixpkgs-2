From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Wed, 06 Dec 2023 18:11:38 +0000
Message-ID: <94011.c1843419796@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-1843419796
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally. The suggestion of just setting both `hostName` and `domain` and relying on `networking.fqdn` doesn't work either:

`networking.domain` sets the NIS domain through `setdomainname()` and the NIS domain is _transient_ only. So it can change any time due to DHCP.

So if you have a DHCP server that pushes a NIS Domain name; it will change underneath your feet and  your `networking.fqdn` will not be the same anymore as your real fqdn leading to really confusing bugs. 

The docs of `networking.domain` are also a bit misleading in this regard. as DHCP will override the `domainname` regardless of whether the option is set:

>         The domain.  It can be left empty if it is auto-detected through DHCP.

For example on EC2 you can have the scenario:

```
networking.hostName = "hello";
networking.domain = "my-domain.com";
```

Then `fqdn` evals to `hello.my-domain.com`

You'd expect `hostname -f` to return `hello.my-domain.com` but it actually returns `hello.my.configured.domain.in.dhcp.option-set.vpc`   (If one configures EC2's DHCP server to broadcast the domain name over DHCP)
