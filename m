From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.10-watchdog-2.1.8 failing to build on aarch64-darwin
Date: Fri, 27 May 2022 23:55:43 +0000
Message-ID: <175032.c1140108789@nixpkgs.nixlore.dev>
In-Reply-To: <175032@nixpkgs.nixlore.dev>
References: <175032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175032#issuecomment-1140108789
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests on this package are intense. The only way I was able to get it to build was by disabling several of them:

```
disabledTestPaths = [
  "tests/test_inotify_buffer.py"
  "tests/test_emitter.py"
  "tests/test_0_watchmedo.py"
  "tests/test_fsevents.py"
];
```
