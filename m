From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hubble: broken build
Date: Sat, 25 Jun 2022 10:13:23 +0000
Message-ID: <178976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178976
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *hubble*

### Build log

https://hydra.nixos.org/build/180878959/nixlog/2
```
=== RUN   Test_getFlowsRequestWithInvalidRawFilters
    flows_test.go:102: 
                Error Trace:    flows_test.go:102
                Error:          Not equal: 
                                expected: "invalid --allowlist flag: failed to decode '{\"invalid\":[\"filters\"]}': proto:\u00a0(line 1:2): unknown field \"invalid\""
                                actual  : "invalid --allowlist flag: failed to decode '{\"invalid\":[\"filters\"]}': proto: (line 1:2): unknown field \"invalid\""
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -invalid --allowlist flag: failed to decode '{"invalid":["filters"]}': proto: (line 1:2): unknown field "invalid"
                                +invalid --allowlist flag: failed to decode '{"invalid":["filters"]}': proto: (line 1:2): unknown field "invalid"
                Test:           Test_getFlowsRequestWithInvalidRawFilters
    flows_test.go:104: 
                Error Trace:    flows_test.go:104
                Error:          Not equal: 
                                expected: "invalid --denylist flag: failed to decode '{\"invalid\":[\"filters\"]}': proto:\u00a0(line 1:2): unknown field \"invalid\""
                                actual  : "invalid --denylist flag: failed to decode '{\"invalid\":[\"filters\"]}': proto: (line 1:2): unknown field \"invalid\""
                                
                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -invalid --denylist flag: failed to decode '{"invalid":["filters"]}': proto: (line 1:2): unknown field "invalid"
                                +invalid --denylist flag: failed to decode '{"invalid":["filters"]}': proto: (line 1:2): unknown field "invalid"
                Test:           Test_getFlowsRequestWithInvalidRawFilters
--- FAIL: Test_getFlowsRequestWithInvalidRawFilters (0.00s)
=== RUN   Test_getFlowFiltersYAML
--- PASS: Test_getFlowFiltersYAML (0.00s)
=== RUN   Test_getFlowsBasic
--- PASS: Test_getFlowsBasic (0.00s)
=== RUN   Test_getFlowsTimeRange
--- PASS: Test_getFlowsTimeRange (0.00s)
=== RUN   Test_getFlowsFilter
--- PASS: Test_getFlowsFilter (0.00s)
FAIL
FAIL    github.com/cilium/hubble/cmd/observe    0.018s
FAIL
```
### Additional context

Maybe related to https://github.com/cilium/hubble/pull/656 and https://github.com/cilium/hubble/pull/655

I've tried to build with Go 1.18 inside nix expression and get the same error, a nix-shell with cmake and go_1_18 can build it OK.

### Notify maintainers

@humancalico

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.14, NixOS, 22.11 (Raccoon), 22.11.20220615.b195759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `""`
 - channels(bryan): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178976
