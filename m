From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to define per-interface hostnames with networkd backend
Date: Fri, 19 Nov 2021 16:18:38 +0000
Message-ID: <146566.c974211572@nixpkgs.nixlore.dev>
In-Reply-To: <146566@nixpkgs.nixlore.dev>
References: <146566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146566#issuecomment-974211572
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

then we don't quite understand your request. in the initial post you asked for networkd SendHostname support, but you don't want to use networkd? the generic config system can only expose what all backends support.

aside: looking at the manpage of `dhcpcd.conf` it looks like your dhcpcd snippet isn't entirely correct. should it be this?
```
interface bond-untrusted
hostname vm-untrusted
hostname_short
```
(no idea whether it should, only going by the fact that dhcpcd.conf does not list an argument for hostname_short.)
