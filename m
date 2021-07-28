From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: enable passthru tests
Date: Wed, 28 Jul 2021 11:02:50 +0000
Message-ID: <131694.c888219089@nixpkgs.nixlore.dev>
In-Reply-To: <131694@nixpkgs.nixlore.dev>
References: <131694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131694#issuecomment-888219089
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ready for review now.  We can see the tests actually ran here: https://github.com/NixOS/nixpkgs/pull/131694/checks?check_run_id=3181050402

TIL In order for the `passthru.tests` to run, [*both*](https://github.com/NixOS/ofborg/blob/26330ecb99e8c9f20a33986d931e3c979f644ef7/ofborg/src/tasks/eval/nixpkgs.rs#L315) of the following conditions need to be met:
  - the commit message must be properly formatted like `<pkg1>, <pkg2>: <text>` ([nixpkgs.rs:384](https://github.com/NixOS/ofborg/blob/26330ecb99e8c9f20a33986d931e3c979f644ef7/ofborg/src/tasks/eval/nixpkgs.rs#L384)), AND
  - the output paths of the packages listed in the commit message must have changed ([nixenv.rs:36](https://github.com/NixOS/ofborg/blob/26330ecb99e8c9f20a33986d931e3c979f644ef7/ofborg/src/nixenv.rs#L36)).
