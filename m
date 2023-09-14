From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Thu, 14 Sep 2023 03:35:44 +0000
Message-ID: <254658.c1718714210@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1718714210
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I realized that  `extraConfigPaths = [ "${./.}/.ruby-version"  ];` works. The problem is that this file: attribute is support only after [bundler 2.4.19](https://github.com/rubygems/rubygems/releases/tag/bundler-v2.4.19) which a recent version. The nix-shell didn't specify the bundler version so it 'wasn't working' because that version of bundler didn't support the version.
