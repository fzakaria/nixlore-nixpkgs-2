From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: 1.1.5 -> 1.2.2
Date: Sun, 16 May 2021 17:05:14 +0000
Message-ID: <123118.c841845408@nixpkgs.nixlore.dev>
In-Reply-To: <123118@nixpkgs.nixlore.dev>
References: <123118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123118#issuecomment-841845408
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that this upgrade fixes the issue. :+1: 

I think this should be included into the 21.05 release, ping @NixOS/nixos-release-managers

ZHF: #122042

> I don't know whether `pcsclite` and `yubikey-personalization` are still needed. I get
> 
> ```
> WARNING: PCSC not available. Smart card protocols will not function.
> ```
> 
> when running `ykman-gui`.

According to the 1.2.0 release notes, ykpers is no longer needed:
```md
* Version 1.2.0 (released 2021-03-16)
 ** Compatibility update for ykman 4.0.
  *** ykman >= 4.0 now required.
  *** Drop dependencies on libusb and libykpers.
```

So we could drop this dependency.

For pcsc, I think that's still required. I don't got such a warning when running ykman-gui... (I have the pcsc service enabled and activated the ccid plugin).
