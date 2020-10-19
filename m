From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc references /etc
Date: Mon, 19 Oct 2020 13:22:23 +0000
Message-ID: <101038.c712152812@nixpkgs.nixlore.dev>
In-Reply-To: <101038@nixpkgs.nixlore.dev>
References: <101038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101038#issuecomment-712152812
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that this is intended for most of these files, but specifically for `/etc/protocols` and `/etc/services`, I doubt anyone overrides those and as outlined in my example, they can be needed in the sandbox, whereas most of the others are either needed even less often or nix actually creates "standins" or passes them (e.g. `/etc/passwd` or `/etc/resolv.conf`) in the sandbox.

That said, go has been using `/etc/protocols` directly from ~`iana_etc`~ `iana-etc` since 6039f2effea02c1ee6a716d0487f787293cd081b, which is from 2013. `/etc/services` was added a few years later.
