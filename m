From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Tue, 12 Sep 2023 05:57:40 +0000
Message-ID: <254658.c1715027622@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1715027622
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @PuercoPop I am not sure if adding .ruby-version file will solve most obvious issue, is that ruby version coming from nixpkgs
> > will not always be same as what specified in .ruby-version
> 
> Not sure what you mean, the .ruby-version will be provided by the user and live in a repo outside of nixpkgs. Do you mean if the ruby version specified in `.ruby-version` doesn't match the ruby-version available on nixpkgs? In my case I'm already specifying the ruby-version using the `.ruby-version` file thanks to [nixpkgs-ruby](https://github.com/bobvanderlinden/nixpkgs-ruby/blob/1b5bbe0a0c37b5ac1969bdb47e83d2f8aedb5984/template/flake.nix#L14). I don't know how popular is nixpkgs-ruby, but I did find it very useful when setting up my ruby environment.
> 
> > here is a workaround for your example repository
> 
> Thanks for the workaround! I can see how it works, I now know how to use runCommand to generate a modified version of the file! Really appreciate it!

I see.

Given `.ruby-version` is pretty common, what if we make `bundlerEnv` generate that file based on `ruby.version` that's passed to `bundlerEnv` ?
