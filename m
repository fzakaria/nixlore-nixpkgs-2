From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: v8 fails to build on darwin
Date: Fri, 04 Feb 2022 12:44:49 +0000
Message-ID: <158076.c1029953964@nixpkgs.nixlore.dev>
In-Reply-To: <158076@nixpkgs.nixlore.dev>
References: <158076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158076#issuecomment-1029953964
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem to be the only issue. After patching the dependency locally, I also get:
> 
> ```
> In file included from ../../src/base/numbers/strtod.cc:9:
> /nix/store/64nxa8d4zwvfycksdf3ahj4rxr2a08gj-libcxx-11.1.0-dev/include/c++/v1/cmath:321:9: error: no member named 'signbit' in the global namespace
> using ::signbit;
>       ~~^
> /nix/store/64nxa8d4zwvfycksdf3ahj4rxr2a08gj-libcxx-11.1.0-dev/include/c++/v1/cmath:322:9: error: no member named 'fpclassify' in the global namespace; did you mean '__fpclassify'?
> using ::fpclassify;
>       ~~^
> /nix/store/vf34267rv2j7kpmcls9rhbcml75f3l63-Libsystem-1238.60.2/include/math.h:130:12: note: '__fpclassify' declared here
> extern int __fpclassify (long double);
> ```

This is a known issue that the Libsystem's math.h conflicts with libcxx
