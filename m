From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Mon, 20 Mar 2023 19:24:05 +0000
Message-ID: <222236.c1476812337@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1476812337
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I had to also enable on my framework was:

```
console.font = null;
```

NixOS still defaults to a 16px font by default and the hidpi upgraded it to a 32px font. Setting it to null will let the kernel choose the right font.

I also had to explicitly disable `fonts.optimizeForVeryHighDPI = false;` since the nixos-hardware module for framework enables hidpi.
