From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Sat, 28 May 2022 00:30:19 +0000
Message-ID: <174804.c1140118496@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1140118496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this delay security updates exactly?

Lets be realistic here: If upstream is not releasing as often as hypothesis is then a python lock file gets updated eventually and is released with the next update and that could be quite a while or in some cases never.

Also we do not want to land in the pitty Go and Rust are already in where you need to check every single package for security related updates which looks like https://github.com/NixOS/nixpkgs/issues/141368

> With these types of overrides [#174804 (files)](https://github.com/NixOS/nixpkgs/pull/174804/files#diff-33ee5643df27fb56c964dcde0e3b5a50ce360c14eaae09efa1c9f62e9247a7fcR24-R28) you're sacrificing correctness in a very hacky and questionable manner.

Widening version constraints is something that is constantly done and required in pythonPackages. Otherwise we couldn't deliver some software at all due to the state of the python ecosystem. Generally all core python maintainers treat version constraints a bit lightly. If there are tests for the package more often than not a version constraint is removed.

Also that particular version constraint should be a noop and could probably be dropped.

> Why else would you use a distro and not just pip install directly?

Because pip is not very correct at all. It happily changes install order of packages which also can effect version constraints and up until recently pip sometimes choose the wrong wheels on alpine. It also can't track which packages you installed and which ones are dependencies, ignores version constraints on future operations and if you supply it with an impossible version constraint scenario you can end up downloading and trying to build every version of every dependency in your entire dependency chain.
