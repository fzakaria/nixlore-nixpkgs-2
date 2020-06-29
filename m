From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim's :ruby is nonfunctional
Date: Mon, 29 Jun 2020 12:21:05 +0000
Message-ID: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The closure (nix beginner here, is that the proper term?) is missing - at least - the `msgpack` gem for nvim's ruby host to operate correctly. In contrast, Python seems OK.

**To Reproduce**

Steps to reproduce the behavior:
1. install neovim (I used `nix-env -iA nixpkgs.neovim` on macOS)
2. `nvim`
3. `:ruby "puts 'foo'"`

**Expected behavior**

It should execute the ruby code without errors and display `foo`.

**Screenshots**

An error occurs:
```
function provider#ruby#Call[8]..remote#host#Require[10]..provider#ruby#Require[8]..provider#Poll, line 4
Vim(if):Error invoking 'poll' on channel 3:^@ch 3 was closed by the client
/nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (B
undler::GemNotFound)
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
^Ifrom /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'
^Ifrom /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby:18:in `<main>'
Failed to load ruby host. You can try to see what happened by starting nvim with $NVIM_RUBY_LOG_FILE set and opening the generated log file. Also, the host stderr is available in messages.
```
Relevant output of nvim's `:checkhealth`
```
health#provider#check
========================================================================
## Clipboard (optional)
  - OK: Clipboard tool found: pbcopy

## Python 2 provider (optional)
  - INFO: Using: g:python_host_prog = "/nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-python"
  - INFO: Executable: /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-python
  - INFO: Python version: 2.7.18
  - INFO: pynvim version: 0.4.1
  - OK: Latest pynvim is installed.

## Python 3 provider (optional)
  - INFO: Using: g:python3_host_prog = "/nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-python3"
  - INFO: Executable: /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-python3
  - INFO: Python version: 3.7.6
  - INFO: pynvim version: 0.4.1
  - OK: Latest pynvim is installed.

## Ruby provider (optional)
  - INFO: Ruby: ruby 2.6.3p62 (2019-04-16 revision 67580) [universal.x86_64-darwin19]
  - INFO: Host: /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby
  - ERROR: Command error (job=14, exit code 1): `/nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby --version` (in '/Users/lloeki')
    Output: /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby:18:in `<main>'
    Stderr: /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/f2akgrgfdir5zvicyh0680frigkq88b6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby:18:in `<main>'
  - ERROR: Failed to run: /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby --version
    - ADVICE:
      - Report this issue with the output of: 
      - /nix/store/rqfzfirv2vprxb1vkngka1h3k85nl0iy-neovim-0.4.3/bin/nvim-ruby --version

## Node.js provider (optional)
  - INFO: Disabled. g:loaded_node_provider=1
```
**Notify maintainers**

@manveru @rvolosatovs @Ma27

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(lloeki): `""`
 - channels(root): `"nixpkgs-20.03pre215281.d69aa0cccb3, nixpkgs-unstable-20.09pre219796.f601ab37c2f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91760
