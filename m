From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 17:03:04 +0000
Message-ID: <161298.c1062000744@nixpkgs.nixlore.dev>
In-Reply-To: <161298@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#issuecomment-1062000744
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 161298` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mpdcron

  9 packages built:

- cewl
- discourse
- discourseAllPlugins
- gitaly
- gitlab
- gitlab-ee
- mastodon
- mikutter
- redmine
```
error: builder for '/nix/store/kz8xlf2rnd6iqkwhdxa6sq70ahspyb43-ruby2.7.5-nokogiri-1.10.3.drv' failed with exit code 1;
       last 10 log lines:
       >       |         ^~~~~~~~~~~~~
       > xml_document.c:511:3: note: in expansion of macro 'rb_scan_args'
       >   511 |   rb_scan_args(argc, argv, "03", &mode, &incl_ns, &with_comments);
       >       |   ^~~~~~~~~~~~
       > make: *** [Makefile:245: xml_document.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/m73ppmzc7342kbvy9gnypq5h26iykgyn-ruby2.7.5-nokogiri-1.10.3/lib/ruby/gems/2.7.0/gems/nokogiri-1.10.3 for inspection.
       > Results logged to /nix/store/m73ppmzc7342kbvy9gnypq5h26iykgyn-ruby2.7.5-nokogiri-1.10.3/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/nokogiri-1.10.3/gem_make.out
       For full logs, run 'nix log /nix/store/kz8xlf2rnd6iqkwhdxa6sq70ahspyb43-ruby2.7.5-nokogiri-1.10.3.drv'.
error: 1 dependencies of derivation '/nix/store/bq06m84isag24530fyd1kxfgv95f1j1r-mpdcron-bundle.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zch3gmprpvlcjkx05m0b0b882x7ip9pn-wrapped-ruby-mpdcron-bundle.drv' failed to build
error: 1 dependencies of derivation '/nix/store/66x3ylrxjxvraqgcwq6zp19xs014zsri-mpdcron-20161228.drv' failed to build
```
