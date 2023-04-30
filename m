From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.19 -> 2.3.4
Date: Sun, 30 Apr 2023 21:19:04 +0000
Message-ID: <225136.c1529141606@nixpkgs.nixlore.dev>
In-Reply-To: <225136@nixpkgs.nixlore.dev>
References: <225136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225136#issuecomment-1529141606
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this (and #219237) were opened, 8826b550a0d519c9adfd5d024ec8557170d34dc5 has broken vagrant on linux (and maybe also on darwin?), with a failure like:
```
running install tests
/nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/conflict.rb:47:in `conflicting_dependencies': undefined method `request' for nil:NilClass (NoMethodError)

    [@failed_dep.dependency, @activated.request.dependency]
                                       ^^^^^^^^
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/exceptions.rb:61:in `conflicting_dependencies'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/exceptions.rb:55:in `initialize'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver.rb:193:in `exception'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver.rb:193:in `raise'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver.rb:193:in `rescue in resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver.rb:191:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/request_set.rb:411:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/request_set.rb:423:in `resolve_current'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:228:in `finish_resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:285:in `block in activate_bin_path'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:283:in `synchronize'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:283:in `activate_bin_path'
        from /nix/store/aizc1q55n18q2gipd109904cf1rvj3i1-vagrant-2.2.19/bin/.vagrant-wrapped:18:in `<main>'
/nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:317:in `raise_error_unless_state': Unable to satisfy the following requirements: (Gem::Resolver::Molinillo::VersionConflict)

- `vagrant (= 2.2.19)` required by `user-specified dependency`
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:299:in `block in unwind_for_conflict'
        from <internal:kernel>:90:in `tap'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:297:in `unwind_for_conflict'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:682:in `attempt_to_activate'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:254:in `process_topmost_state'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolution.rb:182:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver/molinillo/lib/molinillo/resolver.rb:43:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/resolver.rb:190:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/request_set.rb:411:in `resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems/request_set.rb:423:in `resolve_current'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:228:in `finish_resolve'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:285:in `block in activate_bin_path'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:283:in `synchronize'
        from /nix/store/kgcrppkcbpwkfjhhnl2azrlzfhpv9ilb-ruby-3.1.4/lib/ruby/3.1.0/rubygems.rb:283:in `activate_bin_path'
        from /nix/store/aizc1q55n18q2gipd109904cf1rvj3i1-vagrant-2.2.19/bin/.vagrant-wrapped:18:in `<main>'
```
Before this happened, it was arguable whether to proceed with the upgrade (trading newer & working vagrant on linux for broken vagrant on darwin).

But given the current state, I think it's better to upgrade, trading broken vagrant on linux (and presumably darwin) for working vagrant on linux and still-broken on darwin.

Of course ideally we'd have the new version working on darwin too, but I don't have a darwin machine so can't contribute to that.  :(
