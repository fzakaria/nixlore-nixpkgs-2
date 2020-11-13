From: "chooh" <chooh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binstubs die looking for `bundler/setup`
Date: Fri, 13 Nov 2020 18:01:28 +0000
Message-ID: <103299.c726923918@nixpkgs.nixlore.dev>
In-Reply-To: <103299@nixpkgs.nixlore.dev>
References: <103299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103299#issuecomment-726923918
X-GitHub-Login: chooh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at `/nix/store/20nb9mf9cqrgdyi8ljcsrbqll33fnmf2-ruby-dev-2.5.8/bin/bundle` and found that `$GEM_PATH` had been altered with extra paths from nix:
```
Gem.paths = {
  'GEM_PATH' => (
    ENV['GEM_PATH'].to_s.split(File::PATH_SEPARATOR) +
    ["/nix/store/0hxycyxcvfd2mls1znx5ws06dlzwyqqa-bundler-2.1.4/lib/ruby/gems/2.5.0", "/nix/store/qfn1xq5ic1cwmd1iqnqxzl6ns3wk962p-ruby-2.5.8/lib/ruby/gems/2.5.0"]
  ).join(File::PATH_SEPARATOR)
}
```
If I take my example above and run it:
```
GEM_PATH=/nix/store/0hxycyxcvfd2mls1znx5ws06dlzwyqqa-bundler-2.1.4/lib/ruby/gems/2.5.0:/nix/store/qfn1xq5ic1cwmd1iqnqxzl6ns3wk962p-ruby-2.5.8/lib/ruby/gems/2.5.0 rake -T
rake aborted!
No Rakefile found (looking for: rakefile, Rakefile, rakefile.rb, Rakefile.rb)
/Library/Ruby/Gems/2.6.0/gems/rake-12.3.2/exe/rake:27:in `<top (required)>'
(See full trace by running task with --trace)
```
It works as expected.

Furthermore `gem env` shows as follows:
```
  - GEM PATHS:
     - /Users/chooh/project/.direnv/ruby
     - /Users/chooh/.gem/ruby/2.5.0
     - /nix/store/qfn1xq5ic1cwmd1iqnqxzl6ns3wk962p-ruby-2.5.8/lib/ruby/gems/2.5.0
```
There is no `/nix/store/0hxycyxcvfd2mls1znx5ws06dlzwyqqa-bundler-2.1.4/lib/ruby/gems/2.5.0` in the GEM PATHS.
