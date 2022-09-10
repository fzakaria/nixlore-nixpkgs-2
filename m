From: "nateberkopec" <nateberkopec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby-3.2.0-preview2 fails to build
Date: Sat, 10 Sep 2022 02:51:36 +0000
Message-ID: <190612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190612
X-GitHub-Login: nateberkopec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ruby 3.2 preview 2 does not build due to a forbidden reference to /build/

### Steps To Reproduce
```
{ pkgs ? import <nixpkgs> {} }:

let
  ruby = pkgs.ruby.overrideAttrs(attrs: {
    version = "3.2.0-preview2";
    src = pkgs.fetchurl {
      url = "https://cache.ruby-lang.org/pub/ruby/3.2/ruby-3.2.0-preview2.tar.gz";
      sha256 = "8a78fd7a221b86032f96f25c1d852954c94d193b9d21388a9b434e160b7ed891";
    };
    patches = [];
    postPatch = "";
  });
in pkgs.mkShell {
  buildInputs = with pkgs; [
    ruby
  ];
}
```
Fails with:
```
error: builder for '/nix/store/71rkdsgqm8hph32sgprsqyz3rli6palx-ruby-3.2.0-preview2.drv' failed with exit code 1;
       last 10 log lines:
       > shrinking /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/lib/ruby/3.2.0+2/aarch64-linux/json/ext/parser.so
       > shrinking /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/lib/ruby/3.2.0+2/aarch64-linux/json/ext/generator.so
       > shrinking /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/lib/ruby/3.2.0+2/aarch64-linux/stringio.so
       > shrinking /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/bin/ruby
       > gzipping man pages under /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/share/man/
       > strip is /nix/store/lsm1agffk0qv9yym55b3zdzx76gjkxcq-gcc-wrapper-9.5.0/bin/strip
       > stripping (with command strip and flags -S) in /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/lib  /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/bin
       > patching script interpreter paths in /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2
       > checking for references to /build/ in /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2...
       > RPATH of binary /nix/store/wvcqqn64fijh0w6wy3fp2x6kiaizscyc-ruby-3.2.0-preview2/lib/ruby/3.2.0+2/aarch64-linux/enc/iso_8859_15.so contains a forbidden reference to /build/
```
### Notify maintainers
@vrthra @manveru @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.19.1, NixOS, 22.05 (Quokka), 22.05.20220822.491c37a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190612
