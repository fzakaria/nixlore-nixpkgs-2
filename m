From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Thu, 12 Jun 2025 10:24:25 +0000
Message-ID: <113317.c2966048046@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-2966048046
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raboof: I think my old way to add the postrunner gem is too complicated.
I think following https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/ruby.section.md it should be sufficient to add fit4ruby, perobs and postrunner into `pkgs/top-level/ruby-packages.nix`.
Then add `postrunner` in  `pkgs/development/ruby-modules/with-packages/Gemfile`
This fails however as fit4ruby specifies `bindata (~> 2.4.14)`, but nixpkgs has `bindata 2.5.1`.
I opened https://github.com/scrapper/fit4ruby/pull/40 to fix this problem.
Once new versions of fit4ruby and postrunner are release, I will update this PR
