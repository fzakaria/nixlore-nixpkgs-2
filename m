From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.databricks-sql-connector: 2.2.1 -> 2.3.0, python310Packages.python-lz4: 4.3.1 -> 4.3.2
Date: Thu, 23 Feb 2023 08:01:25 +0000
Message-ID: <216884.c1441337782@nixpkgs.nixlore.dev>
In-Reply-To: <216884@nixpkgs.nixlore.dev>
References: <216884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216884#issuecomment-1441337782
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a failing test when building `python3Packages.lz4`
```
=========================== short test summary info ============================
FAILED tests/stream/test_stream_1.py::test_invalid_config_c_5 - MemoryError: Could not allocate double-buffer
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========== 1 failed, 25215 passed, 2701 skipped in 213.60s (0:03:33) ===========
```
It's the last test in a series of memory intensive tests. Should we skip it @costrouc?

UPDATE: This only happened when building on [nixbuild.net](https://nixbuild.net/). I was able to build it locally. It seems like it's builds successfully on this PR's checks, So perhaps not skipping is good.
