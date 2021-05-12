From: "ekpyron" <ekpyron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `solc` package fails during testing phase post build
Date: Wed, 12 May 2021 09:03:04 +0000
Message-ID: <122568.c839601088@nixpkgs.nixlore.dev>
In-Reply-To: <122568@nixpkgs.nixlore.dev>
References: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568#issuecomment-839601088
X-GitHub-Login: ekpyron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently don't mark tests specifically as experimental, but I'll bring it up for discussion, so we might do that in the future.
For now you can consider blacklisting this particular test using ``soltest -t '!yulOptimizerTests/reasoningBasedSimplifier/addmod'`` or all "ReasoningBasedSimplifier" tests with ``soltest -t '!yulOptimizerTests/reasoningBasedSimplifier/*'``.
Apart from this particular test, all others are expected to pass given a matching version of Z3 (and it looks like they indeed do for your build).
