From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] julia: Remove version 0.7 and 1.1
Date: Tue, 15 Sep 2020 04:56:17 +0000
Message-ID: <93333.r488324386@nixpkgs.nixlore.dev>
In-Reply-To: <93333@nixpkgs.nixlore.dev>
References: <93333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93333#pullrequestreview-488324386
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds are broken
```
$ nix build -f . julia_07 julia_11
error: build of '/nix/store/y0w7plv6ziqzypxw4rqdmdksmsxry90w-julia-0.7.0.drv' on 'ssh://build' failed: builder for '/nix/store/y0w7plv6ziqzypxw4rqdmdksmsxry90w-julia-0.7.0.drv' failed with exit code 2
builder for '/nix/store/y0w7plv6ziqzypxw4rqdmdksmsxry90w-julia-0.7.0.drv' failed with exit code 1; last 10 log lines:
    ProcessExitedException()
  Error in testset channels:
  Test Failed at /build/source/test/channels.jl:261
    Expression: isempty(Base.Workqueue)
  ERROR: LoadError: Test run finished with errors
  in expression starting at /build/source/test/runtests.jl:61
  make[1]: *** [Makefile:22: all] Error 1
  make[1]: Leaving directory '/build/source/test'
  make: *** [Makefile:580: testall] Error 2
  builder for '/nix/store/y0w7plv6ziqzypxw4rqdmdksmsxry90w-julia-0.7.0.drv' failed with exit code 2
[0 built (1 failed), 26 copied (276.0 MiB), 101.0 MiB DL]
error: build of '/nix/store/ri1mi3kk10cd29akhwlyd5mxjyi5b3a9-julia-1.1.1.drv', '/nix/store/y0w7plv6ziqzypxw4rqdmdksmsxry90w-julia-0.7.0.drv' failed
```

do you mind adding 2 entries in `pkgs/top-level/alias.nix` which declare that the packages were removed

zabbix example
```
  # added 2020-08-17
  zabbix44 = throw "Zabbix 4.4 is end of life, see https://www.zabbix.com/documentation/current/manual/installation/upgrade_notes_500 for details on upgrading to Zabbix 5.0.";
```
