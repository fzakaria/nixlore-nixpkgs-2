From: "strnglp" <strnglp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby gtk3 gem does not build
Date: Tue, 01 Aug 2023 20:28:14 +0000
Message-ID: <246635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246635
X-GitHub-Login: strnglp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a `Gemfile` with `gem 'gtk3'
2. `bundle lock` to create a `Gemfile.lock`
3. `bundix -i` to generate a `gemset.nix`
4. nix-shell

### Expected behavior
The gtk3 gem should be installed. `

### Additional context
output:
```console
WARNING:  You build with buildroot.
  Build root: /
  Bin dir: /nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/bin
  Gem home: /nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0
  Plugins dir: /nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/plugins
Building native extensions. This could take a while...
ERROR:  Error installing /nix/store/gd1qmbi6iwmnfbr5smhd6x9wxdw19gzc-gdk3-4.1.4.gem:
        ERROR: Failed to build gem native extension.
```
gem_make.out:
```console
current directory: /nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/gems/gdk3-4.1.4/dependency-check
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/bin/ruby -rrubygems /nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/exe/rake RUBYARCHDIR\=/nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/gdk3-4.1.4 RUBYLIBDIR\=/nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/gdk3-4.1.4

rake failed, exit code 1
```
attempt to run rake from the gdk3 directory:
```console
> rake --trace
rake aborted!
LoadError: cannot load such file -- gnome2/rake/package-task
<internal:/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:85:in `require'
<internal:/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:85:in `require'
/nix/store/9qshz8985vdjvc8bax2zhvglp56cb07r-ruby3.1.4-gdk3-4.1.4/lib/ruby/gems/3.1.0/gems/gdk3-4.1.4/Rakefile:20:in `<top (required)>'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/rake_module.rb:29:in `load'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/rake_module.rb:29:in `load_rakefile'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:710:in `raw_load_rakefile'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:104:in `block in load_rakefile'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:186:in `standard_exception_handling'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:103:in `load_rakefile'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:82:in `block in run'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:186:in `standard_exception_handling'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/lib/rake/application.rb:80:in `run'
/nix/store/5nfqbqx2ppvqykj6507khwpbl1mb54kd-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rake-13.0.6/exe/rake:27:in `<top (required)>'
/etc/profiles/per-user/user/bin/rake:25:in `load'
/etc/profiles/per-user/user/bin/rake:25:in `<main>'
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.11 (Tapir), 23.11.20230725.ef99fa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246635
