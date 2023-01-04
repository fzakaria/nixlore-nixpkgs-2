From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Wed, 04 Jan 2023 12:42:56 +0000
Message-ID: <207047.c1370884037@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1370884037
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While yes, the issue you linked does link to memory leak fixes after transmission 3.00, the bug report was created by someone on Ubuntu, after the release of 22.04, so it's likely that the really bad memory leak they're hitting is actually the one caused by the Ubuntu downstream patch.

I've had this overlay (where unstable is `nixos-unstable-small`, as part of `super`, for reasons) :
```
(self: super: {
    transmission = (super.unstable.transmission.overrideAttrs (oA: {
      patches = [];
    })).override { openssl = super.unstable.openssl_legacy; };
  }) ];
```
running for the last two weeks and transmission has been running fine again. Same as before 22.11, where we already were on transmission 3.00.
