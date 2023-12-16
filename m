From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sat, 16 Dec 2023 17:21:09 +0000
Message-ID: <255657.c1858875685@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1858875685
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though, I am not sure if it would make sense to have something like that exported globally in the pkgs scope.

my main motivation for wanting this functionality in fetchZIp or equivalent (i assume that's what you mean with "exported in the `pkgs` scope")
is to be able to use that implementation in my update script via nix-prefetch, instead of having to maintain the implementation in 2 places
(and to have a general solution to this kind of problem available)

> It's quite a balancing act, deciding whether the additional compute needed it worth the storage saving.

unless we're considering enabling it by default, i don't see much of a balancing act
it's not about saving storage, it's about having the source code available on hydra at all,
lack of which which seems to imply additional compute and storage elsewhere, at least in my case
or practically not being able to provide a functioning package, in chromium's case

increasing hydra's limit seems like more of a workaround than a solution to the problem of a large intermediate step
