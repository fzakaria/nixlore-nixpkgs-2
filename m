From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sat, 15 May 2021 18:23:11 +0000
Message-ID: <122374.c841704525@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841704525
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson thank you for pointing this out. Build-time environment definitely presents some challenges to this approach.

The goal is to manage individual dependencies in nix, but not necessarily in nixpkgs. It think the primary use for this is with maintaining private packages. In that context, it is the responsibility of the person maintaining the package to understand what needs to be in the environment. I am definitely not asking the nixpkgs maintainers to return to the days of maintaining a massive set of hex-packages.

For handling OS Environment, I think it is perfectly reasonable to expect the person packaging a library to add environment variables in a preBuild hook. Application Environment is a little trickier. Perhaps a good way is to write a custom configurePhase to write or append to the config/config.exs file. A future version of the buildMix function could provide a way to make that easier if it is a frequent need, though the packager would still need to make sure to apply it to all dependencies.

I definitely understand how having two similar ways of packaging elixir applications can be confusing to newcomers, but I think there is another group of users to consider as well -- happy passive consumers of the latest stable release of nixOS. For those users, this will not be a change at all. buildMix was only very briefly removed from nixpkgs. Failing to merge this in time for the next release, however, will be disruptive for those users.

I am biased, though. I am definitely in that camp of happy passive users. I only show up here when something breaks for me :)
