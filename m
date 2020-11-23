From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenSSH HPN: Update sha256 checksum of the distribution file
Date: Mon, 23 Nov 2020 17:58:03 +0000
Message-ID: <104568.c732326880@nixpkgs.nixlore.dev>
In-Reply-To: <104568@nixpkgs.nixlore.dev>
References: <104568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104568#issuecomment-732326880
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please fix the commit message to match [CONTRIBUTING.MD](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)?

Sorry, and sure, I have made it similar to f8473b1d3984e7305335f296e9a6e956875ba0ea. Please let me know if this is still not right.

> Also, might I ask if and why you use this instead of regular openssh?

Because it provides better performance for file transfers, which I often use `ssh` for.

Also, while I'm here, I wonder if maintainers are open to offer a knob (or option) for experimental [xmss](https://tools.ietf.org/html/rfc8391) key support present in OpenSSH ? For now, I use following overlay (inspired from [FreeBSD port](https://svnweb.freebsd.org/ports/head/security/openssh-portable/Makefile?view=markup&pathrev=555734#l200)) and seems to work fine:

```nix
self: super:
{
  openssh_xmss = super.openssh_hpn.overrideAttrs (old: {
    postConfigure = ''echo "#define WITH_XMSS 1" >>config.h'';
  });
}
```

Thanks!
