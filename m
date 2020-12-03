From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add openjdk15
Date: Thu, 03 Dec 2020 22:41:54 +0000
Message-ID: <100403.c738396160@nixpkgs.nixlore.dev>
In-Reply-To: <100403@nixpkgs.nixlore.dev>
References: <100403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100403#issuecomment-738396160
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we want to maintain the approach of building an ever-growing chain of bootstrap jdks.  It might make more sense to e.g. bootstrap with adoptopenjdk.

It's also the case that any explicit dependencies on `jdk13` or `jdk14` are just tech debt that's gonna come due in a pretty short timeframe (~6 mos, AIUI) -- when OpenJDK stops publishing updates to them, do we mark them insecure?  Or remove them from `all-packages.nix` and update explicit dependencies to `jdk15` etc.?  We should try as hard as we can to avoid baking dependencies on short-lived projects into nixpkgs -- the goal of the new release cadence for OpenJDK, as I understand it, is to encourage quicker adoption of new releases by making them easier to digest, and I think a rolling-release package collection like nixpkgs is better off working with that cadence if at all possible.

Maybe I'm just being optimistic that serious breaking changes like JPMS will be few and far between ... :)
