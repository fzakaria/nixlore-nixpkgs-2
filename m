From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] convos: 6.42 -> 7.02
Date: Tue, 26 Jul 2022 17:51:34 +0000
Message-ID: <176640.c1195797793@nixpkgs.nixlore.dev>
In-Reply-To: <176640@nixpkgs.nixlore.dev>
References: <176640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176640#issuecomment-1195797793
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the checkPhase is flaky. sometimes it succeeds and sometimes it fails
> [...]
> ```
> perl5.34.1-convos>     #   Failed test 'exact match for JSON Pointer "/user/email"'
> perl5.34.1-convos>     #   at t/plugin-auth-header.t line 32.
> perl5.34.1-convos>     #          got: undef
> perl5.34.1-convos>     #     expected: 'admin@convos.chat'
> perl5.34.1-convos>     # Looks like you failed 1 test of 14.
> perl5.34.1-convos> #   Failed test 'admin is required'
> perl5.34.1-convos> #   at t/plugin-auth-header.t line 34.
> ```

Unable to reproduce (yet), seems like some race condition. Pinging @jhthorsen in case he knows :) 

Plan is to `rm t/plugin-auth-header.t` in `preCheck` if this is an upstream bug in the test.
