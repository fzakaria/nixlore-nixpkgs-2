From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes.addons.dns: make corefile configurable
Date: Wed, 28 Jul 2021 20:20:54 +0000
Message-ID: <128886.c888595220@nixpkgs.nixlore.dev>
In-Reply-To: <128886@nixpkgs.nixlore.dev>
References: <128886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128886#issuecomment-888595220
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize where this PR is at the moment,
  - In addition to what @saschagrunert saw, I changed the corefile option to be a `''` string instead of a `"' string and expanded the path of the configuration option in the example.  I think these are non-contentious changes.
  - I changed the commit message to start with `kubernetes: ` instead of `kubernetes.addons.dns: `.  On the upside, the tests ran automatically.  On the downside, they failed with the usual flakyness, so I'm trying to figure out how to re-run them.  Calling `test kubernetes` doesn't work because the kubernetes tests are actually an attrset of an attrset of tests.  Calling `test kubernetes.dns.singlenode ...` works, but only for the first listed test.  I'm currently trying to figure out why that is.
