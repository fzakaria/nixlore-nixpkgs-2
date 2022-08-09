From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: 3.10.0 -> 3.11.2
Date: Tue, 09 Aug 2022 20:45:51 +0000
Message-ID: <185762.c1209871274@nixpkgs.nixlore.dev>
In-Reply-To: <185762@nixpkgs.nixlore.dev>
References: <185762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185762#issuecomment-1209871274
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
=== RUN   TestInputDir_RespectsUlimit
    inputdir_unix_test.go:49: 
                Error Trace:    integration_test.go:57
                                                        inputdir_unix_test.go:49
                Test:           TestInputDir_RespectsUlimit
    inputdir_unix_test.go:49: 
                Error Trace:    integration_test.go:58
                                                        inputdir_unix_test.go:49
                Error:          Not equal: 
                                expected: ""
                                actual  : "{\"level\":\"error\",\"error\":\"failed to render template /private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/in/file_3: failed to open output file '/private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/out/file_3' for writing: open /private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/out/file_3: too many open files\",\"time\":\"2022-08-09T20:43:41Z\"}\n"
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1,2 @@
                                +{"level":"error","error":"failed to render template /private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/in/file_3: failed to open output file '/private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/out/file_3' for writing: open /private/tmp/nix-build-gomplate-3.11.2.drv-0/ulimittestfiles-1626002131/out/file_3: too many open files","time":"2022-08-09T20:43:41Z"}
                                 
                Test:           TestInputDir_RespectsUlimit
    inputdir_unix_test.go:53: assertion failed: 32 (numfiles int) != 23 (int)
--- FAIL: TestInputDir_RespectsUlimit (0.02s)
```

Could do a

```
  preCheck = ''
    ulimit -n 1024
  '';
```

as done in some other places
