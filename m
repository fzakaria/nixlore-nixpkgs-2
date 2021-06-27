From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: Fix match groups
Date: Sun, 27 Jun 2021 15:59:26 +0000
Message-ID: <127889.c869185960@nixpkgs.nixlore.dev>
In-Reply-To: <127889@nixpkgs.nixlore.dev>
References: <127889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127889#issuecomment-869185960
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kudos to attempting to fix it this way and thanks a lot for pointing out the issue in the first place - and apologies for the work necessary to deal with it. I will admit that this PR actually fixed a bug in my configuration as well (`${1}` being wrongly expanded). I tested your change and it does what it says on the tin. There doesn't seem to be much prior art beyond one instance where `environmentVariables` is actually a map. I guess I'd also not necessarily have expected the variables to be prefixed with `$`.

As it looks like there was a recent effort to add token file support to all service discovery methods on the Prometheus side, a rollback of my change might actually be cleaner. That was still missing from 20.09, but 21.05 has a recent enough version (>2.25). So passwords and bearer tokens are solved by `password_file` and `bearer_token_file` respectively.

(I'm not a maintainer though.)
