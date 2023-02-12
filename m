From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `pkgsCross.aarch64-multiplatform.neovim`
Date: Sun, 12 Feb 2023 22:54:01 +0000
Message-ID: <216079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216079
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual failure is in building a ruby-msgpack, but I’m not able to reproduce it more directly than through building `pkgsCross.aarch64-multiplatform.neovim`.

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.neovim`

### Build log
```
#nix log /nix/store/7vppp9nxz083hdgs1ipr18rf2f5fvjd6-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu.drv | cat
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "installPhase" }
installing
buildFlags: 
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/bin
  Gem home: /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0
  Plugins dir: /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/k1998ssx9acqbvg5nxsglz97v4kk5qk2-msgpack-1.5.1.gem:
	ERROR: Failed to build gem native extension.

    current directory: /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/gems/msgpack-1.5.1/ext/msgpack
/nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/bin/ruby -I /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0 extconf.rb
checking for ruby/st.h... *** extconf.rb failed ***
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
	--ruby=/nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/bin/$(RUBY_BASE_NAME)
	--with-ruby-dir
	--without-ruby-dir
	--with-ruby-include
	--without-ruby-include=${ruby-dir}/include
	--with-ruby-lib
	--without-ruby-lib=${ruby-dir}/lib
/nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:471:in `try_do': The compiler failed to generate an executable file. (RuntimeError)
You have to install development tools first.
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:613:in `try_cpp'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:1124:in `block in have_header'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:971:in `block in checking_for'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:361:in `block (2 levels) in postpone'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:331:in `open'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:361:in `block in postpone'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:331:in `open'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:357:in `postpone'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:970:in `checking_for'
	from /nix/store/ckf8k2sqhwgxm0xbncbif2jh5f67d2zi-ruby-2.7.6/lib/ruby/2.7.0/mkmf.rb:1123:in `have_header'
	from extconf.rb:3:in `<main>'

To see why this extension failed to compile, please check the mkmf.log which can be found here:

  /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/msgpack-1.5.1/mkmf.log

extconf failed, exit code 1

Gem files will remain installed in /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/gems/msgpack-1.5.1 for inspection.
Results logged to /nix/store/7j9bwl4nv0qjnhdav21fxmfa56j17dhw-ruby-aarch64-unknown-linux-gnu2.7.6-msgpack-1.5.1-aarch64-unknown-linux-gnu/lib/ruby/gems/2.7.0/extensions/x86_64-linux/2.7.0/msgpack-1.5.1/gem_make.out
```
### Additional context

This is a cross-compilation issue.

### Notify maintainers

ruby-msgpack has no maintainers
cc @manveru, @rvolosatovs for neovim

### Metadata

Reproduction verified at 469aec905bab3be98838c7eb996ceffb2ea44404

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216079
