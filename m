From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vouch-proxy: 0.35.1 -> 0.36.0
Date: Mon, 27 Dec 2021 12:29:39 +0000
Message-ID: <151663.c1001547122@nixpkgs.nixlore.dev>
In-Reply-To: <151663@nixpkgs.nixlore.dev>
References: <151663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151663#issuecomment-1001547122
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail on macos 10.15

```
=== RUN   TestValidateRequestHandlerPerf
{"level":"warn","ts":1640607977.776729,"msg":"set cfg.RootDir from VOUCH_ROOT env var: /private/tmp/nix-build-vouch-proxy-0.36.0.drv-0/source"}
{"level":"warn","ts":1640607977.7791932,"msg":"config file loaded from environmental variable VOUCH_CONFIG: /private/tmp/nix-build-vouch-proxy-0.36.0.drv-0/source/config/testing/handler_email.yml"}
{"level":"info","ts":1640607977.7801201,"msg":"configuring indieauth OAuth with Endpoint https://indielogin.com/auth"}
{"level":"warn","ts":1640607977.7804,"msg":"generating random session.key"}
{"level":"info","ts":1640607977.7805,"msg":"jwtcache: the returned headers for a valid jwt will be cached for 20 minutes"}
    validate_test.go:117: 99th percentile latencies: 19.042334ms
    validate_test.go:118: 95th percentile latencies: 8.293509ms
    validate_test.go:119: 50th percentile latencies: 958.898µs
    validate_test.go:120: mean latencies: 2.600973ms
    validate_test.go:121: max latencies: 61.260962ms
    validate_test.go:122: /validate 95th percentile latency is higher than 1ms
--- FAIL: TestValidateRequestHandlerPerf (5.01s)
```

though this does appear to be a timing-based test.
