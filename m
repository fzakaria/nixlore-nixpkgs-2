From: "tesujimath" <tesujimath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitmproxy uninstallable in NixOS 20.09
Date: Mon, 16 Nov 2020 20:31:33 +0000
Message-ID: <103992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103992
X-GitHub-Login: tesujimath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since upgrading to NixOS 20.09, I cannot install mitmproxy.

**To Reproduce**
With the nixos-20.09 channel
```
$ nix-channel --list
nixos-20.09 https://nixos.org/channels/nixos-20.09

$ nix-shell -p mitmproxy
```

**Expected behavior**
Package is installed.

**Screenshots**
Package fails to install.  Tail of output is as follows:
```
=========================== short test summary info ============================
FAILED test/mitmproxy/net/test_tcp.py::TestSSLUpstreamCertVerificationWBadHostname::test_mode_none_should_pass_without_sni
FAILED test/mitmproxy/net/test_tcp.py::TestSSLUpstreamCertVerificationWValidCertChain::test_mode_strict_w_pemfile_should_pass
FAILED test/mitmproxy/net/test_tcp.py::TestSSLUpstreamCertVerificationWValidCertChain::test_mode_strict_w_confdir_should_pass
FAILED test/mitmproxy/proxy/test_server.py::TestHTTPSUpstreamServerVerificationWTrustedCert::test_verification_w_confdir
FAILED test/mitmproxy/proxy/test_server.py::TestHTTPSUpstreamServerVerificationWTrustedCert::test_verification_w_pemfile
= 5 failed, 1484 passed, 1 deselected, 2 xfailed, 103 warnings in 93.92s (0:01:33) =
builder for '/nix/store/p2pw9y8jsdyll8c1rvsm2wq0yfdk08gn-python3.8-mitmproxy-5.2.drv' failed with exit code 1
error: build of '/nix/store/p2pw9y8jsdyll8c1rvsm2wq0yfdk08gn-python3.8-mitmproxy-5.2.drv' failed
```

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@fpletz @kamilchm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
aji$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/wpfm6lk7dyiafvwa6n3s9dk62yv9h5sk-nix-info
copying path '/nix/store/wpfm6lk7dyiafvwa6n3s9dk62yv9h5sk-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09beta1346.05334ad7852 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(sjg): `"nixos-20.09-20.09.1819.f41c0fc7d8e, nixpkgs-21.03pre251181.dd1b7e377f6"`
 - channels(root): `"nixos-20.09beta1346.05334ad7852"`
 - nixpkgs: `/home/sjg/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103992
