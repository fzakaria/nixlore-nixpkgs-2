From: "Pascal-Vtx" <Pascal-Vtx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubgems broken since upgrade to 3.1.2
Date: Mon, 14 Dec 2020 16:58:55 +0000
Message-ID: <106545.c744574018@nixpkgs.nixlore.dev>
In-Reply-To: <106545@nixpkgs.nixlore.dev>
References: <106545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106545#issuecomment-744574018
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As temporary workaround I use this overlay to revert rubgems back to 3.0.6 :
```
    nixpkgs.overlays = [
      (self: super: {
        ruby = let
          rubygems_3_0_6 = (
            import <nixpkgs/pkgs/development/interpreters/ruby/rubygems> {
              stdenv = super.stdenv; lib = super.lib; fetchurl = super.fetchurl; fetchpatch = super.fetchpatch;
            }).overrideAttrs(oldAttrs: rec {
              version = "3.0.6";
              src = super.fetchurl {
                url = "https://rubygems.org/rubygems/rubygems-${version}.tgz";
                sha256 = "1ca1i4xmggizr59m6p28gprlvshczsbx30q8iyzxb2vj4jn8arzx";
              };
              patches = builtins.filter (x: builtins.isPath x) oldAttrs.patches;
            });
        in
        super.ruby.overrideAttrs(oldAttrs: rec {
          postUnpack = ''
          rm -rf $sourceRoot/{lib,test}/rubygems*
          cp -r ${rubygems_3_0_6}/lib/rubygems* $sourceRoot/lib
          cp -r ${rubygems_3_0_6}/test/rubygems $sourceRoot/test
          '';
        });
      })
    ];

```
