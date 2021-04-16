From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agate: 3.0.1 -> 3.0.2
Date: Fri, 16 Apr 2021 16:58:59 +0000
Message-ID: <118813.c821311118@nixpkgs.nixlore.dev>
In-Reply-To: <118813@nixpkgs.nixlore.dev>
References: <118813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118813#issuecomment-821311118
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @sikmir for letting me know
I did a `nix-collect-garbage` and a rebuild and I reproduced the issue.
Usually this kind of error is due to someone rewriting git history but since this is a change to to `-vendor` it's going to be the rust dependencies.

I checked out the merged commit `e052988` just to see if it could have been a change to rust or `buildRustPackage` but I got the issue there too.
I'm guessing it's a change on crates.io or maybe a flaw in `buildRustPackage` as I'm aware of some efforts to improve it's vendoring
In most cases it's usually best to just update the sha and commit the fix but it's always good to try work out that caused the issue IMO

I'll pop in a PR now
