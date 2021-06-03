From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dnsdist: 1.5.2 -> 1.7.0
Date: Thu, 03 Jun 2021 09:34:17 +0000
Message-ID: <125474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125474
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest release https://dnsdist.org/changelog.html#change-1.7.0. Been using 1.6 and 1.7 it since the `1.6.0-alpha2` on my personal resolvers.

1.7 needs `nghttp2` for outgoing DoH Support (https://dnsdist.org/guides/dns-over-https.html#dns-over-https-doh):

without:
```
$ ./result/bin/dnsdist --version
dnsdist 1.7.0 (Lua 5.2.4)
Enabled features: dns-over-tls(openssl) dns-over-https(DOH) dnscrypt ebpf ipcipher libsodium protobuf re2 recvmmsg/sendmmsg snmp systemd
```
with (note the `outgoing-dns-over-https(nghttp2)`):
```
$ ./result/bin/dnsdist --version
dnsdist 1.7.0 (Lua 5.2.4)
Enabled features: dns-over-tls(openssl) dns-over-https(DOH) dnscrypt ebpf ipcipher libsodium outgoing-dns-over-https(nghttp2) protobuf re2 recvmmsg/sendmmsg snmp systemd
```
----------------------------

Also added a simple NixOS-test and needed to disable 3 tests which require networking:
```
dnsdist> FAIL: testrunner
dnsdist> ================
dnsdist> Running 104 test cases...
dnsdist> Error connecting to new server with address 192.0.2.1:53: connecting socket to 192.0.2.1:53: Network is unreachable
dnsdist> Error connecting to new server with address 192.0.2.2:53: connecting socket to 192.0.2.2:53: Network is unreachable
[...]
dnsdist> Error connecting to new server with address 192.0.2.10:53: connecting socket to 192.0.2.10:53: Network is unreachable
dnsdist> test-dnsdisttcp_cc.cc(213): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnection_BackendNoOOOR": critical check step.request == !d_client ? ExpectedStep::ExpectedRequest::closeClient : ExpectedStep::ExpectedRequest::closeBackend has failed [connect to the backend != close connection to backend]
dnsdist> terminate called after throwing an instance of 'boost::execution_aborted'
dnsdist> unknown location(0): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnection_BackendNoOOOR": signal: SIGABRT (application abort requested)
dnsdist> test-dnsdisttcp_cc.cc(213): last checkpoint
dnsdist> test-dnsdisttcp_cc.cc(213): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnectionOOOR_BackendOOOR": critical check step.request == !d_client ? ExpectedStep::ExpectedRequest::closeClient : ExpectedStep::ExpectedRequest::closeBackend has failed [connect to the backend != close connection to backend]
dnsdist> terminate called recursively
dnsdist> unknown location(0): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnectionOOOR_BackendOOOR": signal: SIGABRT (application abort requested)
dnsdist> test-dnsdisttcp_cc.cc(213): last checkpoint
dnsdist> test-dnsdisttcp_cc.cc(213): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnectionOOOR_BackendNotOOOR": critical check step.request == !d_client ? ExpectedStep::ExpectedRequest::closeClient : ExpectedStep::ExpectedRequest::closeBackend has failed [connect to the backend != close connection to backend]
dnsdist> terminate called recursively
dnsdist> unknown location(0): fatal error: in "test_dnsdisttcp_cc/test_IncomingConnectionOOOR_BackendNotOOOR": signal: SIGABRT (application abort requested)
dnsdist> test-dnsdisttcp_cc.cc(213): last checkpoint
dnsdist> *** 6 failures are detected in the test module "unit"
dnsdist> FAIL testrunner (exit status: 201)
dnsdist> ============================================================================
dnsdist> Testsuite summary for dnsdist 1.6.0
dnsdist> ============================================================================
dnsdist> # TOTAL: 1
dnsdist> # PASS:  0
dnsdist> # SKIP:  0
dnsdist> # XFAIL: 0
dnsdist> # FAIL:  1
dnsdist> # XPASS: 0
dnsdist> # ERROR: 0
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125474
base-commit: 966ea2c020f264b2bdb44c314511b3273a225b47
