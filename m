From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv and groups
Date: Sat, 30 Jan 2021 00:05:32 +0000
Message-ID: <98812.c770113481@nixpkgs.nixlore.dev>
In-Reply-To: <98812@nixpkgs.nixlore.dev>
References: <98812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98812#issuecomment-770113481
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that the behavior is changed by explicitly marking groups as `optional` in the gemfile.

So in your test repo, with this Gemfile:
```
source 'https://rubygems.org'

gem 'rspec'

group :test, optional: true do
  gem 'byebug'
end

group :dev, optional: true do
  gem 'flamegraph'
end
```
With a file like that, I'm able to run rspec in the default shell, but not any of the others:
```
% nix-shell -A default --run "rspec"

No examples found.


Finished in 0.00266 seconds (files took 0.115 seconds to load)
0 examples, 0 failures
```
```
% nix-shell -A test --run "rspec"

Traceback (most recent call last):
        6: from /nix/store/js0x569nf04fcs3mvagicy05qvqhggxc-bundler-env/bin/rspec:18:in `<main>'
        5: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:151:in `setup'
        4: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
        3: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
        2: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `for'
        1: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `loop'
/nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:39:in `block in for': Unable to find a spec satisfying byebug in the set. Perhaps the lockfile is corrupted? (Bundler::GemNotFound)
```
```
% nix-shell -A dev --run "rspec"

Traceback (most recent call last):
        6: from /nix/store/6y6mz8b2sxrnp171p6qlgxhw47qkjw94-bundler-env/bin/rspec:18:in `<main>'
        5: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:151:in `setup'
        4: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
        3: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
        2: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `for'
        1: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `loop'
/nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:39:in `block in for': Unable to find a spec satisfying flamegraph in the set. Perhaps the lockfile is corrupted? (Bundler::GemNotFound)
```
Even the `all` shell breaks.
```
% nix-shell -A all --run "rspec"

Traceback (most recent call last):
        6: from /nix/store/zivxf6m593bl0lay9wzyfkj0g98hrfyy-bundler-env/bin/rspec:18:in `<main>'
        5: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:151:in `setup'
        4: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
        3: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
        2: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `for'
        1: from /nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:21:in `loop'
/nix/store/1cjlqqnv1h67lr7qy23b6i3x6bbxd7y9-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:39:in `block in for': Unable to find a spec satisfying byebug in the set. Perhaps the lockfile is corrupted? (Bundler::GemNotFound)
```
