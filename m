From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.2.1 -> 1.3.0
Date: Tue, 22 Feb 2022 00:37:57 +0000
Message-ID: <159136.c1047321566@nixpkgs.nixlore.dev>
In-Reply-To: <159136@nixpkgs.nixlore.dev>
References: <159136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159136#issuecomment-1047321566
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dywedir, I think a little more caution is warranted when merging PRs like this. This PR resulted in Starship no longer building on `x86_64-darwin` and `aarch64-darwin`, the latter of which still hasn't received a fix. 

It's definitely annoying that @ofborg checks on `x86_64-darwin` often seem to hang a lot these days and it's a drag to wait around for someone to run `nixpkgs-review` to confirm that it builds, but in this case the @ofborg check for `aarch64-darwin` did explicitly fail (and the package previously didn't have any build issues on that system). 

I think the right call would have been to hold off on merging until the build failure was addressed, rather then merging, leaving folks like me (who's running Nix on `aarch64-darwin` system) unable to update our `nixpkgs-unstable` (unless we take the time to implement a workaround in our configs) until someone gets around to pushing a fix.
