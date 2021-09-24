From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foreman: 0.78.0 -> 0.87.2
Date: Fri, 24 Sep 2021 13:41:34 +0000
Message-ID: <137086.c926634168@nixpkgs.nixlore.dev>
In-Reply-To: <137086@nixpkgs.nixlore.dev>
References: <137086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137086#issuecomment-926634168
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm the `PLATFORM` change in Gemfile.lock seems to now prevent starting foreman in anything other than x86_64-linux.
```
$ foreman --help
Traceback (most recent call last):
	3: from /nix/store/7g9fqv28yfhv8r74gm13pj15wrckvxgp-foreman-0.87.2/bin/foreman:19:in `<main>'
	2: from /nix/store/s153awgiyhpwvwr02nlwkpygj3lnyb58-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler.rb:143:in `setup'
	1: from /nix/store/s153awgiyhpwvwr02nlwkpygj3lnyb58-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:431:in `validate_runtime!'
/nix/store/s153awgiyhpwvwr02nlwkpygj3lnyb58-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:462:in `validate_platforms!': Your bundle only supports platforms ["x86_64-linux"] but your local platform is arm64-darwin-20. Add the current platform to the lockfile with `bundle lock --add-platform arm64-darwin-20` and try again. (Bundler::ProductionError)
```
Is that a product of bundling with bundler 2.2 rather than 2.1, or something else?
