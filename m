From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.5.0 -> 1.6.0
Date: Fri, 25 Feb 2022 04:40:39 +0000
Message-ID: <161762.c1050515921@nixpkgs.nixlore.dev>
In-Reply-To: <161762@nixpkgs.nixlore.dev>
References: <161762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161762#issuecomment-1050515921
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review might be hiding it? I was seeing a test failure in:
```console
not ok 102 Don't wait for disowned background jobs to finish because of open FDs (#205)
# (in test file test/bats.bats, line 1255)
#   `run -0 bats --show-output-of-passing-tests --tap "${FIXTURE_ROOT}/issue-205.bats"' failed, expected exit code 0, got 1
```

(it's because this test is relying on /proc/ to find open fds on linux, but needs lsof to do it on macOS; so it's failing down under the test fixture because it isn't available)
