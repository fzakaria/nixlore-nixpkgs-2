From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby's mkmf produces Makefiles with incorrect paths
Date: Fri, 10 Jun 2022 05:27:05 +0000
Message-ID: <177130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177130
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ruby's `mkmf` library produces a `Makefile` containing the linker flag `-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ruby-2.7.6/lib`. Both Ruby 3.1.2p20 and Ruby 2.7.6 produce `Makefile`s with that exact same path.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create the file `extconf.rb` with the following two lines.
   ```ruby
   require 'mkmf'
   create_makefile('bug')
   ```
2. Run `nix-shell --pure -p ruby`. (Or `nix-shell --pure -p ruby_3_1`.)
3. Run `ruby extconf.rb`
4. Examine the `Makefile`.

Here's the output when I follow these steps.

```console
% printf "require 'mkmf'\ncreate_makefile('bug')\n" > extconf.rb
% nix-shell --pure -p ruby_3_1

[nix-shell:~/programming/extconf-bug]$ ruby extconf.rb
creating Makefile

[nix-shell:~/programming/extconf-bug]$ grep eeeee Makefile
ldflags  = -L. -fstack-protector-strong -L/nix/store/kajnjyc3340hqd3hby7fz7hdw26aa9dy-gettext-0.21/lib -L/nix/store/k8nl69w6vyks538qxdx62al8g9z394w7-file-5.41/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ruby-2.7.6/lib -L/nix/store/v6fvmjvp520s0vg15zsfpvn01rpy7vzi-libffi-3.4.2-dev/lib -L/nix/store/xkngbsr08qm90qrz7ngckf38anval8bi-ncurses-6.3-dev/lib -L/nix/store/5k4yvh7dsndny15zf7wjk5hs3pp7vs6w-zlib-1.2.12-dev/lib -L/nix/store/azp0qdvjmcws7hj2b5pzj68v4vpp7p6b-openssl-1.1.1o-dev/lib -L/nix/store/mbmnl59rfaj6kww61w3pwgdvdqib14nz-gdbm-1.23/lib -L/nix/store/6fpbrnj9v3babx03zj07zk03msbqnpja-libyaml-0.2.5/lib -L/nix/store/hxygwa1k49my5b8k8nm3nqjjr12ayj02-libiconv-50/lib -L/nix/store/knxwdpj06dziskmzhqrqgrab5a4g6wlp-libobjc-11.0.0/lib -L/nix/store/4qwaj5hmblwdhblk7vfxwg0hbqngjf03-libobjc-11.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-clang-wrapper-11.1.0/resource-root/lib -L/nix/store/lg0ykg3q8rdmpilhiqwxvas3wdpx890s-libSystem-11.0.0/lib
```

### Expected behavior
I expect this to produce a `Makefile` without the linker flag to the nonexistent path.

### Notify maintainers
@vrthra @manveru @marsam

### Metadata

```console
% nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/9is81fx0kgpggn91wpqak6nzmrn1l5d5-DarwinTools-1
  /nix/store/wca7qkln6jf20w5m3aqbsqvvq105m8ma-nix-info
copying path '/nix/store/9is81fx0kgpggn91wpqak6nzmrn1l5d5-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/wca7qkln6jf20w5m3aqbsqvvq105m8ma-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.0`
 - channels(steve): `"nixpkgs-21.11-darwin-21.11-darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177130
