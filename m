From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Tue, 13 Dec 2022 17:49:45 +0000
Message-ID: <205526.c1349276942@nixpkgs.nixlore.dev>
In-Reply-To: <205526@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#issuecomment-1349276942
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! Neat idea to use the `CacheDirectory=`. Two thoughts:

- Using `RuntimeDirectory=` has the benefit that systemd takes care of the lifecycle management, particularly cleaning up the directory. That's a behavior I'd like to keep, particularly if we silently migrate users to another directory (that would happen right away, for example, when using the `ephemeral` option).
- In some of our runners, we have been using `CacheDirectory=` for cache artifacts.

I think my preferred implementation would introduce a new module option `workingDirectory` which defaults to using `RuntimeDirectory=` but accepts an arbitrary, user-defined directory which we'd purge after/before every run.
