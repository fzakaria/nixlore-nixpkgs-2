From: "rajivr" <rajivr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling SD card image for Rasperry Pi (armv6l) on `nixos-unstable` branch fails
Date: Sun, 27 Jun 2021 11:54:16 +0000
Message-ID: <126755.c869149243@nixpkgs.nixlore.dev>
In-Reply-To: <126755@nixpkgs.nixlore.dev>
References: <126755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126755#issuecomment-869149243
X-GitHub-Login: rajivr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @samueldr.

Based on @cleverca22 suggestion (Thanks for the suggestion!), I was able to get this to work, with the following overlay to `nixpkgs`.

```
overlays = [
  (final: super: {
    makeModulesClosure = x:
      super.makeModulesClosure (x // { allowMissing = true; });
  })
];
```
