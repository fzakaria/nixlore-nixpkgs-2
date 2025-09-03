From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nokogiri build failure when building ruby+rails environment
Date: Wed, 03 Sep 2025 20:33:15 +0000
Message-ID: <190084.c3250694555@nixpkgs.nixlore.dev>
In-Reply-To: <190084@nixpkgs.nixlore.dev>
References: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084#issuecomment-3250694555
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @brianmay @kirillrdy I'm running into this issue but :

> ```
> nix shell nixpkgs#bundler nixpkgs#protobuf nixpkgs#gnumake nixpkgs#gcc
> BUNDLE_FORCE_RUBY_PLATFORM=true bundle install
> BUNDLE_FORCE_RUBY_PLATFORM=true bundle update nokogiri
> bundix
> ```
The above is not working to fix the issue, I'm still running into the same issue, I can share the original Gemfile lock : https://gitlab.com/kalilinux/packages/beef-xss/-/blob/kali/master/Gemfile.lock?ref_type=heads
```ruby
nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/rubygems/dependency.rb:301:in `to_specs': Could not find 'mini_portile2' (~> 2.8.2) among 87 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/y3ggwyysg1s61rdgf25rnw8nxrkrfzb8-ruby3.3-racc-1.8.1/lib/ruby/gems/3.3.0:/nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/gems/3.3.0:/nix/store/di7rvkp3qlkxk0qncvb81vm7z0cbc95p-ruby3.3-nokogiri-1.18.9/lib/ruby/gems/3.3.0' , execute `gem env` for more information
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/rubygems/dependency.rb:313:in `to_spec'
        from /nix/store/xk96lh29cjq0ak8zf89as6yk3wj7zh0x-ruby-3.3.6/lib/ruby/3.3.0/rubygems/core_ext/kernel_gem.rb:56:in `gem'
        from extconf.rb:440:in `process_recipe'
        from extconf.rb:1071:in `<main>'
```
EDIT : It did fix it actually, I had to delete my gemset.nix file, sorry for the ping.
