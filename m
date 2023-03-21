From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin.core: avoid unnecessary dependency on texlinks
Date: Tue, 21 Mar 2023 18:57:55 +0000
Message-ID: <222323.c1478430667@nixpkgs.nixlore.dev>
In-Reply-To: <222323@nixpkgs.nixlore.dev>
References: <222323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222323#issuecomment-1478430667
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently we have [util-linux](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/util-linux/default.nix#L13) (via [po4a](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/Po4a/default.nix#L1)) as a reverse-dependency.

~It's not immediately obvious to me what it's used for, maybe we can get rid of it.~
[Apparently](https://github.com/mquinson/po4a/commit/ca300ad0758996ae0cf33ba8d091434345417534), when translating tex files, it sometimes follows includes and tries to locate the included file with kpathsea so that it can also be translated. (Of course this feature doesn't even work in nixpkgs since the texlive dependency is not propagated, texlive is only available in the build environment to make the checks pass).

Anyway, this change looks reasonable to me and the tests also pass on x86_64-linux.
