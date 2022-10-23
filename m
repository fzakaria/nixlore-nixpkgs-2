From: "delta1" <delta1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Jekyll site due to Nokogiri failures
Date: Sun, 23 Oct 2022 17:32:39 +0000
Message-ID: <185841.c1288160564@nixpkgs.nixlore.dev>
In-Reply-To: <185841@nixpkgs.nixlore.dev>
References: <185841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185841#issuecomment-1288160564
X-GitHub-Login: delta1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a temporary solution, try replacing `nokogiri`'s hash in `gemset.nix` with ` sha256-ecJ5KYsvIv1Odg9JmQx5MENrrBsc/v97rP8ZLzDt6jw=` and re-running?

Nix noob here: I tried this, it got further and then errored on:
```
/nix/store/czca9a081q3dpd8qp5nzqz2581pw7336-ruby-2.7.6/lib/ruby/2.7.0/rubygems/dependency.rb:311:in `to_specs': Could not find 'mini_portile2' (~> 2.8.0) among 56 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/53kzvld7j8bzc6513szk91s8187zbmlm-ruby2.7.6-racc-1.6.0/lib/ruby/gems/2.7.0:/nix/store/czca9a081q3dpd8qp5nzqz2581pw7336-ruby-2.7.6/lib/ruby/gems/2.7.0:/nix/store/yya1pfng5cdx2pf953iy0y6xvsw2b8aw-ruby2.7.6-nokogiri-1.13.9/lib/ruby/gems/2.7.0' , execute `gem env` for more information
        from /nix/store/czca9a081q3dpd8qp5nzqz2581pw7336-ruby-2.7.6/lib/ruby/2.7.0/rubygems/dependency.rb:323:in `to_spec'
        from /nix/store/czca9a081q3dpd8qp5nzqz2581pw7336-ruby-2.7.6/lib/ruby/2.7.0/rubygems/core_ext/kernel_gem.rb:62:in `gem'
        from extconf.rb:420:in `process_recipe'
        from extconf.rb:933:in `<main>'

```
