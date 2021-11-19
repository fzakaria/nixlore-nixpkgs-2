From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 00:46:08 +0000
Message-ID: <146566.c973597592@nixpkgs.nixlore.dev>
In-Reply-To: <146566@nixpkgs.nixlore.dev>
References: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566#issuecomment-973597592
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, seems like `dhcpcd` can be configured as I want, this works:

```
networking.useDHCP = false;
networking.dhcpcd.enable = true;
networking.dhcpcd.extraConfig = ''

interface bond-untrusted
hostname_short vm-untrusted
hostname vm-untrusted

interface bond-infra
hostname_short vm
hostname vm
'';
```

Though I think that `networkd` backend needs to be improved.
