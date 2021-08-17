From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's :ruby is nonfunctional
Date: Tue, 17 Aug 2021 03:10:43 +0000
Message-ID: <91760.c899959667@nixpkgs.nixlore.dev>
In-Reply-To: <91760@nixpkgs.nixlore.dev>
References: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760#issuecomment-899959667
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, here you go:

`"$(nix eval --raw nixpkgs.neovim)/bin/nvim-ruby" --version`
```
Traceback (most recent call last):
	9: from /nix/store/ykq21h7w2cijcky9l98anv28ji6ppg21-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
	8: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'
	7: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
	6: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'
	5: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'
	4: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
	3: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'
	2: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'
	1: from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'
/nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)
```
`nvim -u NONE -c ':checkhealth'`
```
## Ruby provider (optional)
  - INFO: Ruby: ruby 2.7.4p191 (2021-07-07) [x86_64-linux]
  - INFO: Host: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby
  - ERROR: Command error (job=9, exit code 1): `/nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version` (in '/home/riley')
    Output: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
    Stderr: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
  - ERROR: Failed to run: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
    - ADVICE:
      - Report this issue with the output of: 
      - /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
```
`nix-shell --pure -p neovim --command "nvim -u NONE -c ':checkhealth'"`
```
## Ruby provider (optional)
  - INFO: Ruby: ruby 2.7.4p191 (2021-07-07) [x86_64-linux]
  - INFO: Host: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby
  - ERROR: Command error (job=9, exit code 1): `/nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version` (in '/home/riley')
    Output: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
    Stderr: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
  - ERROR: Failed to run: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
    - ADVICE:
      - Report this issue with the output of: 
      - /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
```
