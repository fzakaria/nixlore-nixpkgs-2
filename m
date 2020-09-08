From: "stravid" <stravid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailcatcher Ruby gem with native extension broken on macOS
Date: Tue, 08 Sep 2020 05:12:32 +0000
Message-ID: <96908.c688622283@nixpkgs.nixlore.dev>
In-Reply-To: <96908@nixpkgs.nixlore.dev>
References: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908#issuecomment-688622283
X-GitHub-Login: stravid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl is this the information you are looking for?

```
$ gcc --version
Configured with: --prefix=/Library/Developer/CommandLineTools/usr --with-gxx-include-dir=/usr/include/c++/4.2.1
Apple LLVM version 10.0.0 (clang-1000.10.44.2)
Target: x86_64-apple-darwin17.7.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
```

When I attempt to use clang from nixpkgs the build fails again with [this log](https://gist.github.com/stravid/6b146472dee3de8726ca375c6052346f).

```
$ nix-shell -p clang openssl darwin.apple_sdk.frameworks.Security darwin.apple_sdk.frameworks.Foundation

$ ruby --version
ruby 2.6.6p146 (2020-03-31 revision 67876) [x86_64-darwin17]

$ gem install eventmachine -v 1.0.9.1
[...]
43 warnings and 8 errors generated.
make: *** [Makefile:237: em.o] Error 1

make failed, exit code 2

Gem files will remain installed in /Users/david/.gem/ruby/2.6.6/gems/eventmachine-1.0.9.1 for inspection.
Results logged to /Users/david/.gem/ruby/2.6.6/extensions/x86_64-darwin-17/2.6.0-static/eventmachine-1.0.9.1/gem_make.out
```

Can you tell what is happening? Is my local toolchain so old that it still works (by accident) with the native eventmachine code?
