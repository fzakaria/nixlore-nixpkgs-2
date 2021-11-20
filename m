From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmbootstrap: 1.30.0 -> 1.39.0
Date: Sat, 20 Nov 2021 18:41:02 +0000
Message-ID: <146576.c974693560@nixpkgs.nixlore.dev>
In-Reply-To: <146576@nixpkgs.nixlore.dev>
References: <146576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146576#issuecomment-974693560
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Setting up a $HOME and [configuring git](https://gitlab.com/postmarketOS/pmbootstrap/-/blob/master/.ci/prepare.sh#L25) seems to fix a small number of tests but pmbootstrap is very dependent on the directory it sets up with [pmbootstrap init](https://gitlab.com/postmarketOS/pmbootstrap/-/blob/master/.ci/prepare.sh#L29), so I think we are lucky ~2/3 of tests work without that setup.

Since the `pmbootstrap init` clones two repos and immediately starts pulling its configuration from one of them I think it might be a lot of effort and is probably only one precondition for many of the disabled pmboostrap tests.
