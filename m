From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.6.3 -> 14.7.0
Date: Sun, 23 Jan 2022 11:24:37 +0000
Message-ID: <156299.c1019464002@nixpkgs.nixlore.dev>
In-Reply-To: <156299@nixpkgs.nixlore.dev>
References: <156299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156299#issuecomment-1019464002
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build: 
```
ar: /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0/src/ruby/ext/grpc/libs/opt/libaddress_
sorting.a: No such file or directory
make: *** [Makefile:875: /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0/src/ruby/ext/grpc
/libs/opt/libaddress_sorting.a] Error 1
ar: /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0/src/ruby/ext/grpc/libs/opt/libre2.a: No such file or directory
make: *** [Makefile:2408: /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0/src/ruby/ext/grpc/libs/opt/libre2.a] Error 1
make: Leaving directory '/nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0'
*** extconf.rb failed ***
Could not create Makefile due to some reason, probably lack of necessary
libraries and/or headers.  Check the mkmf.log file for more details.  You may
need configuration options.

Provided configuration options:
        --with-opt-dir
        --without-opt-dir
        --with-opt-include
        --without-opt-include=${opt-dir}/include
        --with-opt-lib
        --without-opt-lib=${opt-dir}/lib
        --with-make-prog
        --without-make-prog
        --srcdir=.
        --curdir
        --ruby=/nix/store/f51yp2p28akc8677zlyrwrn35g5j3yg8-ruby-2.7.5/bin/$(RUBY_BASE_NAME)

extconf failed, exit code 1

Gem files will remain installed in /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/gems/grpc-1.42.0 for inspection.
Results logged to /nix/store/p1i590rgfbcflyafb1zimg7jcaa9dfr8-ruby2.7.5-grpc-1.42.0/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/grpc-1.42.0/gem_make.out
builder for '/nix/store/1mi1719as6p82df3gr5g081m8i2w4ksv-ruby2.7.5-grpc-1.42.0.drv' failed with exit code 1
cannot build derivation '/nix/store/c6yd6fvc54nlpkgw8xcyks19mnihs58j-gitlab-env-14.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ayvy2n5k6gnjm0nlnhy7bs9jiq5hr2sw-gitlab-14.7.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ayvy2n5k6gnjm0nlnhy7bs9jiq5hr2sw-gitlab-14.7.0.drv' failed
```

Will need to dig deeper to find the cause for the build failure.
