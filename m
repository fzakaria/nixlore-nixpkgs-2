From: "ekpyron" <ekpyron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `solc` package fails during testing phase post build
Date: Wed, 12 May 2021 08:34:15 +0000
Message-ID: <122568.c839581078@nixpkgs.nixlore.dev>
In-Reply-To: <122568@nixpkgs.nixlore.dev>
References: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568#issuecomment-839581078
X-GitHub-Login: ekpyron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: the component being tested there, i.e. the "ReasoningBasedSimplifier", is a highly experimental optimizer stage that is not enabled unless it is explicitly requested, partly because it is not always deterministic in its current state (see https://docs.soliditylang.org/en/v0.8.4/yul.html?highlight=ReasoningBasedSimplifier#optimization-step-sequence). This particular test is known to sometimes produce differing results even with a matching version of Z3.
So this test potentially failing in the test suite is indeed a known issue and nothing to worry about.
