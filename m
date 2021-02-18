From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Thu, 18 Feb 2021 09:27:24 +0000
Message-ID: <113230.c781208385@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-781208385
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-fmt is still running. So far I have seen the following issues:

```
builder for '/nix/store/55p1rlsmp3gh4xg2hdwkycf026qhfd8y-galene-0.2.drv' failed with exit code 1; last 10 log lines:
  === RUN   TestDuration
  --- PASS: TestDuration (0.00s)
  === RUN   TestTime
      rtptime_test.go:46: Expected 4000, got 121696
  --- FAIL: TestTime (0.01s)
  === RUN   TestNTP
  --- PASS: TestNTP (0.00s)
  FAIL
  FAIL      github.com/jech/galene/rtptime  0.034s
  FAIL
```

```
builder for '/nix/store/c7wl3r5b6rv1riqq94pf1v6s8ws1in13-ipfs-cluster-0.13.1.drv' failed with exit code 1; last 10 log lines:
  === RUN   TestClustersPeerRejoin
  2021-02-18T08:30:25.157Z     ERROR   cluster leaving cluster: crdt consensus component cannot remove peers
  --- PASS: TestClustersPeerRejoin (11.04s)
  === RUN   TestClusterSecretFormat
  --- PASS: TestClusterSecretFormat (0.00s)
  === RUN   TestSimplePNet
  --- PASS: TestSimplePNet (3.05s)
  FAIL
  FAIL   github.com/ipfs/ipfs-cluster    563.179s
  FAIL
```

```
builder for '/nix/store/rkbdbggpnb8rh4wdmx5amrhs0na2qjsd-python3.7-dask-gateway-server-0.9.0.drv' failed with exit code 1; last 10 log lines:
  setting SOURCE_DATE_EPOCH to timestamp 1604523679 of file dask-gateway-server-0.9.0/setup.cfg
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  running bdist_wheel
  running build
  running build_proxy
  go: cannot find main module; see 'go help modules'
```
Go 1.16 switches to go modules by default. Setting GO111MODULE=off should fix that last issue.

```
builder for '/nix/store/r3mfs64adxjap81ksg9bc5zarfpxpkf0-prometheus-2.23.0.drv' failed with exit code 1; last 10 log lines:
      --- FAIL: TestQueryLog/rule_queries,_[::1]:15000 (11.71s)
      --- PASS: TestQueryLog/api_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.52s)
      --- PASS: TestQueryLog/console_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.53s)
      --- SKIP: TestQueryLog/rule_queries,_[::1]:15000,_enabled_at_start,_with_prefix_/foobar (0.00s)
      --- PASS: TestQueryLog/api_queries,_[::1]:15000,_with_prefix_/foobar (0.54s)
      --- PASS: TestQueryLog/console_queries,_[::1]:15000,_with_prefix_/foobar (0.52s)
      --- SKIP: TestQueryLog/rule_queries,_[::1]:15000,_with_prefix_/foobar (0.00s)
  FAIL
  FAIL     github.com/prometheus/prometheus/cmd/prometheus 60.244s
  FAIL
```
