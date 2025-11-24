From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Mon, 24 Nov 2025 10:26:46 +0000
Message-ID: <94011.c3569994648@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-3569994648
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suominen from earlier in this thread:

> Also note that `boot.kernel.sysctl."kernel.hostname"` is not a workaround at all. As then it means you'll have a transient hostname. Which will be overriden immediately by DHCP once the network is up.

```
$ sysctl -w kernel.hostname=nixos.some.domain
$ hostnamectl
     Static hostname: nixos
  Transient hostname: nixos.some.domain
                  ...
```

`kernel.hostname` can be a workaround for some cases, but it still doesn't set the systemd *static* hostname. Because of this and the earlier-mentioned [systemd docs](https://www.man7.org/linux/man-pages/man1/hostnamectl.1.html), I still think we should allow FQDN `networking.hostName`s:

> The static and transient hostnames must each be either a single DNS label (a string composed of 7-bit ASCII lower-case characters and no spaces or dots, limited to the format allowed for DNS domain name labels), or a sequence of such labels separated by single dots that forms a valid DNS FQDN.
