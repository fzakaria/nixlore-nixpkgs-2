From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20220429 -> 20230407
Date: Thu, 23 Mar 2023 13:01:55 +0000
Message-ID: <222716.c1481156532@nixpkgs.nixlore.dev>
In-Reply-To: <222716@nixpkgs.nixlore.dev>
References: <222716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222716#issuecomment-1481156532
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI I tried this out as well, but I got stuck at [neomutt/neomutt#3773](https://github.com/neomutt/neomutt/issues/3773) (yes, I still have to do the proper valgrind ^^)

Strange, I'm not running into this.
If I may advise, I run with:
```
    package = pkgs.enableDebugging ((pkgs.neomutt.override {
      enableLua = true;
      enableZstd = true;
      enableMixmaster = true;
    }).overrideAttrs (old: {
      # Undefined behavior + address sanitizer.
      configureFlags = "--asan --ubsan";
    }));
```

for maximal "early" detection of issues. It does not have a big impact on performance IMHO.
