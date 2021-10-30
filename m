From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs doesn't cross-compile to non-executable hostPlatform
Date: Sat, 30 Oct 2021 23:06:37 +0000
Message-ID: <142651.c955605847@nixpkgs.nixlore.dev>
In-Reply-To: <142651@nixpkgs.nixlore.dev>
References: <142651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142651#issuecomment-955605847
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding additional context to this: I've successfully been able to build by using an i686 build platform and the following overlay:

```
    nodejs-cross = super.nodejs-14_x.overrideAttrs (old: {
      preConfigure = ''
         export CC_host="${self.stdenv.buildPlatform.config}-gcc"
         export CXX_host="${self.stdenv.buildPlatform.config}-g++"
         export LINK_host="${self.stdenv.buildPlatform.config}-g++ -Wl,-lstdc++ -Wl,-lm -B${self.buildPackages.stdenv.glibc}/lib"
      '';
      depsBuildBuild = with self.buildPackages; [ stdenv.cc stdenv.glibc libuv zlib openssl ];
    });
```

I suspect this isn't quite the right fix though for a number of reasons.

I also wasn't able to find a way to cross-compile from x86-64 to armv6l. It seems one needs a buildPlatform side toolchain with 32-bit support, which would suggest a multiStdenv for the buildPlatform but not the hostPlatform, and I'm not sure how to accomplish that.
