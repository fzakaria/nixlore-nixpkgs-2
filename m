From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Fri, 12 Feb 2021 12:33:04 +0000
Message-ID: <112764.c778169185@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778169185
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see this as a really good reason to avoid patches which trigger a "treewide" recalculation of cargoSha256 attributes, but is there any thing specifically I need to do in this instance by way of this PR? Sorry if I'm missing something obvious - thanks!

I think it only has a bearing on *whether* we want to make this change and if so, when (perhaps it is better timed just before the next release?), rather than any modifications to the PR itself.

Also, if we are breaking all Cargo vendoring hashes anyway, we should probably decide if we want to use `pname` at all. It's a bit strange that the output is dependent on the name at all, rather than just the content hash, and removing `pname` would also bring it in line with the defaults of some other frequently-used fetchers (`fetchzip, fetchFromGitHub, fetchFromGitLab, etc.).

Pinging @jonringer as one of the release managers of 21.05.
