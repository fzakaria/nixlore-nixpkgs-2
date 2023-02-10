From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnspython: checks fail with CERTIFICATE_VERIFY_FAILED when using optimized python
Date: Fri, 10 Feb 2023 18:26:42 +0000
Message-ID: <215710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215710
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Python built with `enableOptimizations = true` is unable to build `dnspython` because the check phase fails.
```bash
python3.10-dnspython> =========================== short test summary info ============================
python3.10-dnspython> FAILED tests/test_async.py::AsyncTests::testQueryTLS - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_async.py::AsyncTests::testQueryTLSWithSocket - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_query.py::QueryTests::testQueryTLS - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_query.py::QueryTests::testQueryTLSWithSocket - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> ========== 4 failed, 1104 passed, 83 skipped, 15 deselected in 2.29s ===========
```
### Steps To Reproduce

Flake to reproduce:
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs =
    { self
    , nixpkgs
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        overlays = [
          (final: prev: {
            python310 = prev.python310.override {
              enableOptimizations = true;
              packageOverrides = python-final: python-prev: {
                fixedDnspython = python-final.dnspython.overrideAttrs (oldAttrs: {
                  disabledTests = oldAttrs.disabledTests or [ ] ++ [ "testQueryTLS" ];
                });
              };
            };
          })
        ];
      };
    in
    {
      packages.${system} = {
        dnspython = pkgs.python310Packages.dnspython;
        fixedDnspython = pkgs.python310Packages.fixedDnspython;
      };
    };
}
```
The command `nix build .#dnspython` should succeed, but it instead fails with the following trace:
```bash
python3.10-dnspython> Sourcing python-remove-tests-dir-hook
python3.10-dnspython> Sourcing python-catch-conflicts-hook.sh
python3.10-dnspython> Sourcing python-remove-bin-bytecode-hook.sh
python3.10-dnspython> Sourcing setuptools-build-hook
python3.10-dnspython> Using setuptoolsBuildPhase
python3.10-dnspython> Using setuptoolsShellHook
python3.10-dnspython> Sourcing pip-install-hook
python3.10-dnspython> Using pipInstallPhase
python3.10-dnspython> Sourcing python-imports-check-hook.sh
python3.10-dnspython> Using pythonImportsCheckPhase
python3.10-dnspython> Sourcing python-namespaces-hook
python3.10-dnspython> Sourcing python-catch-conflicts-hook.sh
python3.10-dnspython> Sourcing setuptools-check-hook
python3.10-dnspython> Using setuptoolsCheckPhase
python3.10-dnspython> Sourcing pytest-check-hook
python3.10-dnspython> Using pytestCheckPhase
python3.10-dnspython> Removing setuptoolsCheckPhase
python3.10-dnspython> unpacking sources
python3.10-dnspython> unpacking source archive /nix/store/515y1j772a4bx8bip06xqzz4v41rk6sm-dnspython-2.2.1.tar.gz
python3.10-dnspython> source root is dnspython-2.2.1
python3.10-dnspython> setting SOURCE_DATE_EPOCH to timestamp 1646608986 of file dnspython-2.2.1/PKG-INFO
python3.10-dnspython> patching sources
python3.10-dnspython> configuring
python3.10-dnspython> no configure script, doing nothing
python3.10-dnspython> building
python3.10-dnspython> Executing setuptoolsBuildPhase
python3.10-dnspython> /nix/store/z3nhw4q1dgdz0z6pms19md9fwd61ckki-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/config/setupcfg.py:508: SetuptoolsDeprecationWarning: The license_file parameter is deprecated, use license_files instead.
python3.10-dnspython>   warnings.warn(msg, warning_class)
python3.10-dnspython> running bdist_wheel
python3.10-dnspython> running build
python3.10-dnspython> running build_py
python3.10-dnspython> creating build
python3.10-dnspython> creating build/lib
python3.10-dnspython> creating build/lib/dns
python3.10-dnspython> copying dns/zonefile.py -> build/lib/dns
python3.10-dnspython> copying dns/zone.py -> build/lib/dns
python3.10-dnspython> copying dns/xfr.py -> build/lib/dns
python3.10-dnspython> copying dns/wire.py -> build/lib/dns
python3.10-dnspython> copying dns/win32util.py -> build/lib/dns
python3.10-dnspython> copying dns/versioned.py -> build/lib/dns
python3.10-dnspython> copying dns/version.py -> build/lib/dns
python3.10-dnspython> copying dns/update.py -> build/lib/dns
python3.10-dnspython> copying dns/ttl.py -> build/lib/dns
python3.10-dnspython> copying dns/tsigkeyring.py -> build/lib/dns
python3.10-dnspython> copying dns/tsig.py -> build/lib/dns
python3.10-dnspython> copying dns/transaction.py -> build/lib/dns
python3.10-dnspython> copying dns/tokenizer.py -> build/lib/dns
python3.10-dnspython> copying dns/set.py -> build/lib/dns
python3.10-dnspython> copying dns/serial.py -> build/lib/dns
python3.10-dnspython> copying dns/rrset.py -> build/lib/dns
python3.10-dnspython> copying dns/reversename.py -> build/lib/dns
python3.10-dnspython> copying dns/resolver.py -> build/lib/dns
python3.10-dnspython> copying dns/renderer.py -> build/lib/dns
python3.10-dnspython> copying dns/rdatatype.py -> build/lib/dns
python3.10-dnspython> copying dns/rdataset.py -> build/lib/dns
python3.10-dnspython> copying dns/rdataclass.py -> build/lib/dns
python3.10-dnspython> copying dns/rdata.py -> build/lib/dns
python3.10-dnspython> copying dns/rcode.py -> build/lib/dns
python3.10-dnspython> copying dns/query.py -> build/lib/dns
python3.10-dnspython> copying dns/opcode.py -> build/lib/dns
python3.10-dnspython> copying dns/node.py -> build/lib/dns
python3.10-dnspython> copying dns/namedict.py -> build/lib/dns
python3.10-dnspython> copying dns/name.py -> build/lib/dns
python3.10-dnspython> copying dns/message.py -> build/lib/dns
python3.10-dnspython> copying dns/ipv6.py -> build/lib/dns
python3.10-dnspython> copying dns/ipv4.py -> build/lib/dns
python3.10-dnspython> copying dns/inet.py -> build/lib/dns
python3.10-dnspython> copying dns/immutable.py -> build/lib/dns
python3.10-dnspython> copying dns/grange.py -> build/lib/dns
python3.10-dnspython> copying dns/flags.py -> build/lib/dns
python3.10-dnspython> copying dns/exception.py -> build/lib/dns
python3.10-dnspython> copying dns/enum.py -> build/lib/dns
python3.10-dnspython> copying dns/entropy.py -> build/lib/dns
python3.10-dnspython> copying dns/edns.py -> build/lib/dns
python3.10-dnspython> copying dns/e164.py -> build/lib/dns
python3.10-dnspython> copying dns/dnssec.py -> build/lib/dns
python3.10-dnspython> copying dns/asyncresolver.py -> build/lib/dns
python3.10-dnspython> copying dns/asyncquery.py -> build/lib/dns
python3.10-dnspython> copying dns/asyncbackend.py -> build/lib/dns
python3.10-dnspython> copying dns/_trio_backend.py -> build/lib/dns
python3.10-dnspython> copying dns/_immutable_ctx.py -> build/lib/dns
python3.10-dnspython> copying dns/_immutable_attr.py -> build/lib/dns
python3.10-dnspython> copying dns/_curio_backend.py -> build/lib/dns
python3.10-dnspython> copying dns/_asyncio_backend.py -> build/lib/dns
python3.10-dnspython> copying dns/_asyncbackend.py -> build/lib/dns
python3.10-dnspython> copying dns/__init__.py -> build/lib/dns
python3.10-dnspython> creating build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/util.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/txtbase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/tlsabase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/svcbbase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/nsbase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/mxbase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/euibase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/dsbase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/dnskeybase.py -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/__init__.py -> build/lib/dns/rdtypes
python3.10-dnspython> creating build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/__init__.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/ZONEMD.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/X25.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/URI.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/TXT.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/TSIG.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/TLSA.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/TKEY.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/SSHFP.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/SPF.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/SOA.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/SMIMEA.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/RT.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/RRSIG.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/RP.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/PTR.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/OPT.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/OPENPGPKEY.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NSEC3PARAM.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NSEC3.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NSEC.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NS.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NINFO.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/NID.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/MX.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/LP.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/LOC.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/L64.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/L32.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/ISDN.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/HIP.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/HINFO.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/GPOS.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/EUI64.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/EUI48.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/DS.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/DNSKEY.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/DNAME.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/DLV.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CSYNC.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CNAME.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CERT.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CDS.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CDNSKEY.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/CAA.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/AVC.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/AMTRELAY.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> copying dns/rdtypes/ANY/AFSDB.py -> build/lib/dns/rdtypes/ANY
python3.10-dnspython> creating build/lib/dns/rdtypes/CH
python3.10-dnspython> copying dns/rdtypes/CH/__init__.py -> build/lib/dns/rdtypes/CH
python3.10-dnspython> copying dns/rdtypes/CH/A.py -> build/lib/dns/rdtypes/CH
python3.10-dnspython> creating build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/__init__.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/WKS.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/SVCB.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/SRV.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/PX.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/NSAP_PTR.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/NSAP.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/NAPTR.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/KX.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/IPSECKEY.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/HTTPS.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/DHCID.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/APL.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/AAAA.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/rdtypes/IN/A.py -> build/lib/dns/rdtypes/IN
python3.10-dnspython> copying dns/zone.pyi -> build/lib/dns
python3.10-dnspython> copying dns/update.pyi -> build/lib/dns
python3.10-dnspython> copying dns/tsigkeyring.pyi -> build/lib/dns
python3.10-dnspython> copying dns/rrset.pyi -> build/lib/dns
python3.10-dnspython> copying dns/reversename.pyi -> build/lib/dns
python3.10-dnspython> copying dns/resolver.pyi -> build/lib/dns
python3.10-dnspython> copying dns/rdataset.pyi -> build/lib/dns
python3.10-dnspython> copying dns/rdata.pyi -> build/lib/dns
python3.10-dnspython> copying dns/query.pyi -> build/lib/dns
python3.10-dnspython> copying dns/py.typed -> build/lib/dns
python3.10-dnspython> copying dns/node.pyi -> build/lib/dns
python3.10-dnspython> copying dns/name.pyi -> build/lib/dns
python3.10-dnspython> copying dns/message.pyi -> build/lib/dns
python3.10-dnspython> copying dns/inet.pyi -> build/lib/dns
python3.10-dnspython> copying dns/exception.pyi -> build/lib/dns
python3.10-dnspython> copying dns/entropy.pyi -> build/lib/dns
python3.10-dnspython> copying dns/e164.pyi -> build/lib/dns
python3.10-dnspython> copying dns/dnssec.pyi -> build/lib/dns
python3.10-dnspython> copying dns/asyncresolver.pyi -> build/lib/dns
python3.10-dnspython> copying dns/asyncquery.pyi -> build/lib/dns
python3.10-dnspython> copying dns/asyncbackend.pyi -> build/lib/dns
python3.10-dnspython> copying dns/rdtypes/txtbase.pyi -> build/lib/dns/rdtypes
python3.10-dnspython> copying dns/rdtypes/dnskeybase.pyi -> build/lib/dns/rdtypes
python3.10-dnspython> /nix/store/z3nhw4q1dgdz0z6pms19md9fwd61ckki-python3.10-setuptools-65.6.3/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
python3.10-dnspython>   warnings.warn(
python3.10-dnspython> installing to build/bdist.linux-x86_64/wheel
python3.10-dnspython> running install
python3.10-dnspython> running install_lib
python3.10-dnspython> creating build/bdist.linux-x86_64
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncbackend.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncquery.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncresolver.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/dnssec.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/e164.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/entropy.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/exception.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/inet.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/message.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/name.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/node.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/py.typed -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/query.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdata.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdataset.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/resolver.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/reversename.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rrset.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/tsigkeyring.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/update.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/zone.pyi -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/dnskeybase.pyi -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/txtbase.pyi -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/A.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/AAAA.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/APL.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/DHCID.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/HTTPS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/IPSECKEY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/KX.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/NAPTR.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/NSAP.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/NSAP_PTR.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/PX.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/SRV.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/SVCB.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/WKS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> copying build/lib/dns/rdtypes/IN/__init__.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/IN
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dns/rdtypes/CH
python3.10-dnspython> copying build/lib/dns/rdtypes/CH/A.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/CH
python3.10-dnspython> copying build/lib/dns/rdtypes/CH/__init__.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/CH
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/AFSDB.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/AMTRELAY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/AVC.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CAA.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CDNSKEY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CDS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CERT.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CNAME.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/CSYNC.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/DLV.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/DNAME.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/DNSKEY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/DS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/EUI48.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/EUI64.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/GPOS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/HINFO.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/HIP.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/ISDN.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/L32.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/L64.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/LOC.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/LP.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/MX.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NID.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NINFO.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NS.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NSEC.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NSEC3.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/NSEC3PARAM.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/OPENPGPKEY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/OPT.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/PTR.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/RP.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/RRSIG.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/RT.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/SMIMEA.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/SOA.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/SPF.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/SSHFP.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/TKEY.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/TLSA.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/TSIG.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/TXT.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/URI.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/X25.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/ZONEMD.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/ANY/__init__.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes/ANY
python3.10-dnspython> copying build/lib/dns/rdtypes/__init__.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/dnskeybase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/dsbase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/euibase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/mxbase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/nsbase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/svcbbase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/tlsabase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/txtbase.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/rdtypes/util.py -> build/bdist.linux-x86_64/wheel/dns/rdtypes
python3.10-dnspython> copying build/lib/dns/__init__.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_asyncbackend.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_asyncio_backend.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_curio_backend.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_immutable_attr.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_immutable_ctx.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/_trio_backend.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncbackend.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncquery.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/asyncresolver.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/dnssec.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/e164.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/edns.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/entropy.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/enum.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/exception.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/flags.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/grange.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/immutable.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/inet.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/ipv4.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/ipv6.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/message.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/name.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/namedict.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/node.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/opcode.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/query.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rcode.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdata.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdataclass.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdataset.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rdatatype.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/renderer.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/resolver.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/reversename.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/rrset.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/serial.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/set.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/tokenizer.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/transaction.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/tsig.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/tsigkeyring.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/ttl.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/update.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/version.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/versioned.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/win32util.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/wire.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/xfr.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/zone.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> copying build/lib/dns/zonefile.py -> build/bdist.linux-x86_64/wheel/dns
python3.10-dnspython> running install_egg_info
python3.10-dnspython> running egg_info
python3.10-dnspython> creating dnspython.egg-info
python3.10-dnspython> writing dnspython.egg-info/PKG-INFO
python3.10-dnspython> writing dependency_links to dnspython.egg-info/dependency_links.txt
python3.10-dnspython> writing requirements to dnspython.egg-info/requires.txt
python3.10-dnspython> writing top-level names to dnspython.egg-info/top_level.txt
python3.10-dnspython> writing manifest file 'dnspython.egg-info/SOURCES.txt'
python3.10-dnspython> reading manifest file 'dnspython.egg-info/SOURCES.txt'
python3.10-dnspython> adding license file 'LICENSE'
python3.10-dnspython> writing manifest file 'dnspython.egg-info/SOURCES.txt'
python3.10-dnspython> Copying dnspython.egg-info to build/bdist.linux-x86_64/wheel/dnspython-2.2.1-py3.10.egg-info
python3.10-dnspython> running install_scripts
python3.10-dnspython> creating build/bdist.linux-x86_64/wheel/dnspython-2.2.1.dist-info/WHEEL
python3.10-dnspython> creating 'dist/dnspython-2.2.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
python3.10-dnspython> adding 'dns/__init__.py'
python3.10-dnspython> adding 'dns/_asyncbackend.py'
python3.10-dnspython> adding 'dns/_asyncio_backend.py'
python3.10-dnspython> adding 'dns/_curio_backend.py'
python3.10-dnspython> adding 'dns/_immutable_attr.py'
python3.10-dnspython> adding 'dns/_immutable_ctx.py'
python3.10-dnspython> adding 'dns/_trio_backend.py'
python3.10-dnspython> adding 'dns/asyncbackend.py'
python3.10-dnspython> adding 'dns/asyncbackend.pyi'
python3.10-dnspython> adding 'dns/asyncquery.py'
python3.10-dnspython> adding 'dns/asyncquery.pyi'
python3.10-dnspython> adding 'dns/asyncresolver.py'
python3.10-dnspython> adding 'dns/asyncresolver.pyi'
python3.10-dnspython> adding 'dns/dnssec.py'
python3.10-dnspython> adding 'dns/dnssec.pyi'
python3.10-dnspython> adding 'dns/e164.py'
python3.10-dnspython> adding 'dns/e164.pyi'
python3.10-dnspython> adding 'dns/edns.py'
python3.10-dnspython> adding 'dns/entropy.py'
python3.10-dnspython> adding 'dns/entropy.pyi'
python3.10-dnspython> adding 'dns/enum.py'
python3.10-dnspython> adding 'dns/exception.py'
python3.10-dnspython> adding 'dns/exception.pyi'
python3.10-dnspython> adding 'dns/flags.py'
python3.10-dnspython> adding 'dns/grange.py'
python3.10-dnspython> adding 'dns/immutable.py'
python3.10-dnspython> adding 'dns/inet.py'
python3.10-dnspython> adding 'dns/inet.pyi'
python3.10-dnspython> adding 'dns/ipv4.py'
python3.10-dnspython> adding 'dns/ipv6.py'
python3.10-dnspython> adding 'dns/message.py'
python3.10-dnspython> adding 'dns/message.pyi'
python3.10-dnspython> adding 'dns/name.py'
python3.10-dnspython> adding 'dns/name.pyi'
python3.10-dnspython> adding 'dns/namedict.py'
python3.10-dnspython> adding 'dns/node.py'
python3.10-dnspython> adding 'dns/node.pyi'
python3.10-dnspython> adding 'dns/opcode.py'
python3.10-dnspython> adding 'dns/py.typed'
python3.10-dnspython> adding 'dns/query.py'
python3.10-dnspython> adding 'dns/query.pyi'
python3.10-dnspython> adding 'dns/rcode.py'
python3.10-dnspython> adding 'dns/rdata.py'
python3.10-dnspython> adding 'dns/rdata.pyi'
python3.10-dnspython> adding 'dns/rdataclass.py'
python3.10-dnspython> adding 'dns/rdataset.py'
python3.10-dnspython> adding 'dns/rdataset.pyi'
python3.10-dnspython> adding 'dns/rdatatype.py'
python3.10-dnspython> adding 'dns/renderer.py'
python3.10-dnspython> adding 'dns/resolver.py'
python3.10-dnspython> adding 'dns/resolver.pyi'
python3.10-dnspython> adding 'dns/reversename.py'
python3.10-dnspython> adding 'dns/reversename.pyi'
python3.10-dnspython> adding 'dns/rrset.py'
python3.10-dnspython> adding 'dns/rrset.pyi'
python3.10-dnspython> adding 'dns/serial.py'
python3.10-dnspython> adding 'dns/set.py'
python3.10-dnspython> adding 'dns/tokenizer.py'
python3.10-dnspython> adding 'dns/transaction.py'
python3.10-dnspython> adding 'dns/tsig.py'
python3.10-dnspython> adding 'dns/tsigkeyring.py'
python3.10-dnspython> adding 'dns/tsigkeyring.pyi'
python3.10-dnspython> adding 'dns/ttl.py'
python3.10-dnspython> adding 'dns/update.py'
python3.10-dnspython> adding 'dns/update.pyi'
python3.10-dnspython> adding 'dns/version.py'
python3.10-dnspython> adding 'dns/versioned.py'
python3.10-dnspython> adding 'dns/win32util.py'
python3.10-dnspython> adding 'dns/wire.py'
python3.10-dnspython> adding 'dns/xfr.py'
python3.10-dnspython> adding 'dns/zone.py'
python3.10-dnspython> adding 'dns/zone.pyi'
python3.10-dnspython> adding 'dns/zonefile.py'
python3.10-dnspython> adding 'dns/rdtypes/__init__.py'
python3.10-dnspython> adding 'dns/rdtypes/dnskeybase.py'
python3.10-dnspython> adding 'dns/rdtypes/dnskeybase.pyi'
python3.10-dnspython> adding 'dns/rdtypes/dsbase.py'
python3.10-dnspython> adding 'dns/rdtypes/euibase.py'
python3.10-dnspython> adding 'dns/rdtypes/mxbase.py'
python3.10-dnspython> adding 'dns/rdtypes/nsbase.py'
python3.10-dnspython> adding 'dns/rdtypes/svcbbase.py'
python3.10-dnspython> adding 'dns/rdtypes/tlsabase.py'
python3.10-dnspython> adding 'dns/rdtypes/txtbase.py'
python3.10-dnspython> adding 'dns/rdtypes/txtbase.pyi'
python3.10-dnspython> adding 'dns/rdtypes/util.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/AFSDB.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/AMTRELAY.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/AVC.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CAA.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CDNSKEY.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CDS.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CERT.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CNAME.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/CSYNC.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/DLV.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/DNAME.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/DNSKEY.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/DS.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/EUI48.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/EUI64.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/GPOS.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/HINFO.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/HIP.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/ISDN.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/L32.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/L64.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/LOC.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/LP.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/MX.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NID.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NINFO.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NS.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NSEC.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NSEC3.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/NSEC3PARAM.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/OPENPGPKEY.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/OPT.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/PTR.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/RP.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/RRSIG.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/RT.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/SMIMEA.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/SOA.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/SPF.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/SSHFP.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/TKEY.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/TLSA.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/TSIG.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/TXT.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/URI.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/X25.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/ZONEMD.py'
python3.10-dnspython> adding 'dns/rdtypes/ANY/__init__.py'
python3.10-dnspython> adding 'dns/rdtypes/CH/A.py'
python3.10-dnspython> adding 'dns/rdtypes/CH/__init__.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/A.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/AAAA.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/APL.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/DHCID.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/HTTPS.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/IPSECKEY.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/KX.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/NAPTR.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/NSAP.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/NSAP_PTR.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/PX.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/SRV.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/SVCB.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/WKS.py'
python3.10-dnspython> adding 'dns/rdtypes/IN/__init__.py'
python3.10-dnspython> adding 'dnspython-2.2.1.dist-info/LICENSE'
python3.10-dnspython> adding 'dnspython-2.2.1.dist-info/METADATA'
python3.10-dnspython> adding 'dnspython-2.2.1.dist-info/WHEEL'
python3.10-dnspython> adding 'dnspython-2.2.1.dist-info/top_level.txt'
python3.10-dnspython> adding 'dnspython-2.2.1.dist-info/RECORD'
python3.10-dnspython> removing build/bdist.linux-x86_64/wheel
python3.10-dnspython> Finished executing setuptoolsBuildPhase
python3.10-dnspython> installing
python3.10-dnspython> Executing pipInstallPhase
python3.10-dnspython> /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/dnspython-2.2.1/dist /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/dnspython-2.2.1
python3.10-dnspython> Processing ./dnspython-2.2.1-py3-none-any.whl
python3.10-dnspython> Installing collected packages: dnspython
python3.10-dnspython> Successfully installed dnspython-2.2.1
python3.10-dnspython> /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/dnspython-2.2.1
python3.10-dnspython> Finished executing pipInstallPhase
python3.10-dnspython> pythonOutputDistPhase
python3.10-dnspython> Executing pythonOutputDistPhase
python3.10-dnspython> Finished executing pythonOutputDistPhase
python3.10-dnspython> post-installation fixup
python3.10-dnspython> shrinking RPATHs of ELF executables and libraries in /nix/store/9wammpbigpfi6f1vm2a2if14q45ba0sp-python3.10-dnspython-2.2.1
python3.10-dnspython> checking for references to /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/ in /nix/store/9wammpbigpfi6f1vm2a2if14q45ba0sp-python3.10-dnspython-2.2.1...
python3.10-dnspython> patching script interpreter paths in /nix/store/9wammpbigpfi6f1vm2a2if14q45ba0sp-python3.10-dnspython-2.2.1
python3.10-dnspython> stripping (with command strip and flags -S) in  /nix/store/9wammpbigpfi6f1vm2a2if14q45ba0sp-python3.10-dnspython-2.2.1/lib
python3.10-dnspython> shrinking RPATHs of ELF executables and libraries in /nix/store/1l8rc22rydxc49idx0dks40hfmxzshl0-python3.10-dnspython-2.2.1-dist
python3.10-dnspython> checking for references to /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/ in /nix/store/1l8rc22rydxc49idx0dks40hfmxzshl0-python3.10-dnspython-2.2.1-dist...
python3.10-dnspython> patching script interpreter paths in /nix/store/1l8rc22rydxc49idx0dks40hfmxzshl0-python3.10-dnspython-2.2.1-dist
python3.10-dnspython> Executing pythonRemoveTestsDir
python3.10-dnspython> Finished executing pythonRemoveTestsDir
python3.10-dnspython> running install tests
python3.10-dnspython> no Makefile or custom installCheckPhase, doing nothing
python3.10-dnspython> pythonCatchConflictsPhase
python3.10-dnspython> pythonRemoveBinBytecodePhase
python3.10-dnspython> pythonImportsCheckPhase
python3.10-dnspython> Executing pythonImportsCheckPhase
python3.10-dnspython> Check whether the following modules can be imported: dns
python3.10-dnspython> pytestCheckPhase
python3.10-dnspython> Executing pytestCheckPhase
python3.10-dnspython> ============================= test session starts ==============================
python3.10-dnspython> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
python3.10-dnspython> rootdir: /tmp/nix-build-python3.10-dnspython-2.2.1.drv-0/dnspython-2.2.1
python3.10-dnspython> collected 1206 items / 15 deselected / 1191 selected                           
python3.10-dnspython> tests/test_address.py ....                                               [  0%]
python3.10-dnspython> tests/test_async.py ........s.sss..FF......s.......                      [  2%]
python3.10-dnspython> tests/test_bugs.py .......                                               [  3%]
python3.10-dnspython> tests/test_constants.py .....                                            [  3%]
python3.10-dnspython> tests/test_dnssec.py sssssssssssssssssssssssss..............             [  7%]
python3.10-dnspython> tests/test_doh.py sssssssssssss                                          [  8%]
python3.10-dnspython> tests/test_edns.py ..............                                        [  9%]
python3.10-dnspython> tests/test_entropy.py .....                                              [  9%]
python3.10-dnspython> tests/test_exceptions.py .....                                           [ 10%]
python3.10-dnspython> tests/test_flags.py ............                                         [ 11%]
python3.10-dnspython> tests/test_generate.py .................                                 [ 12%]
python3.10-dnspython> tests/test_grange.py ..........                                          [ 13%]
python3.10-dnspython> tests/test_immutable.py .........                                        [ 14%]
python3.10-dnspython> tests/test_message.py ..............s................................... [ 18%]
python3.10-dnspython> ...........                                                              [ 19%]
python3.10-dnspython> tests/test_name.py ............s.............s.......................... [ 23%]
python3.10-dnspython> ..........................ss.........s.......................s.......... [ 29%]
python3.10-dnspython> .........................sss...................                          [ 33%]
python3.10-dnspython> tests/test_namedict.py ......................                            [ 35%]
python3.10-dnspython> tests/test_nsec3.py ..                                                   [ 35%]
python3.10-dnspython> tests/test_nsec3_hash.py ...                                             [ 36%]
python3.10-dnspython> tests/test_ntoaaton.py .............................................     [ 39%]
python3.10-dnspython> tests/test_processing_order.py ..........                                [ 40%]
python3.10-dnspython> tests/test_query.py ..FF.................ssssssssssss..                  [ 43%]
python3.10-dnspython> tests/test_rdata.py .................................................... [ 48%]
python3.10-dnspython> ..........s.........................                                     [ 51%]
python3.10-dnspython> tests/test_rdataset.py ..s...............                                [ 52%]
python3.10-dnspython> tests/test_rdtypeandclass.py ..........................                  [ 54%]
python3.10-dnspython> tests/test_rdtypeanydnskey.py ..                                         [ 54%]
python3.10-dnspython> tests/test_rdtypeanyeui.py ........................                      [ 57%]
python3.10-dnspython> tests/test_rdtypeanyloc.py ....                                          [ 57%]
python3.10-dnspython> tests/test_rdtypeanytkey.py ....                                         [ 57%]
python3.10-dnspython> tests/test_renderer.py ....                                              [ 58%]
python3.10-dnspython> tests/test_resolution.py ..............................                  [ 60%]
python3.10-dnspython> tests/test_resolver.py ...........................s..............s...... [ 64%]
python3.10-dnspython> ........s.....................sssssss                                    [ 67%]
python3.10-dnspython> tests/test_rrset.py .s....................                               [ 69%]
python3.10-dnspython> tests/test_rrset_reader.py ............                                  [ 70%]
python3.10-dnspython> tests/test_serial.py ...........                                         [ 71%]
python3.10-dnspython> tests/test_set.py ........................................               [ 74%]
python3.10-dnspython> tests/test_svcb.py ................                                      [ 76%]
python3.10-dnspython> tests/test_tokenizer.py ................................................ [ 80%]
python3.10-dnspython>                                                                          [ 80%]
python3.10-dnspython> tests/test_transaction.py .............................................  [ 84%]
python3.10-dnspython> tests/test_tsig.py ..................                                    [ 85%]
python3.10-dnspython> tests/test_tsigkeyring.py .......                                        [ 86%]
python3.10-dnspython> tests/test_ttl.py .......                                                [ 86%]
python3.10-dnspython> tests/test_update.py .......................                             [ 88%]
python3.10-dnspython> tests/test_wire.py .......                                               [ 89%]
python3.10-dnspython> tests/test_xfr.py ...........................ssss                        [ 91%]
python3.10-dnspython> tests/test_zone.py .......s............................................. [ 96%]
python3.10-dnspython> .................................                                        [ 99%]
python3.10-dnspython> tests/test_zonedigest.py ...........                                     [100%]
python3.10-dnspython> =================================== FAILURES ===================================
python3.10-dnspython> ___________________________ AsyncTests.testQueryTLS ____________________________
python3.10-dnspython> self = <tests.test_async.AsyncTests testMethod=testQueryTLS>
python3.10-dnspython>     @unittest.skipIf(not _ssl_available, "SSL not available")
python3.10-dnspython>     def testQueryTLS(self):
python3.10-dnspython>         for address in query_addresses:
python3.10-dnspython>             qname = dns.name.from_text('dns.google.')
python3.10-dnspython>             async def run():
python3.10-dnspython>                 q = dns.message.make_query(qname, dns.rdatatype.A)
python3.10-dnspython>                 return await dns.asyncquery.tls(q, address, timeout=2)
python3.10-dnspython> >           response = self.async_run(run)
python3.10-dnspython> tests/test_async.py:338:
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> tests/test_async.py:188: in async_run
python3.10-dnspython>     return runner(afunc())
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/runners.py:44: in run
python3.10-dnspython>     return loop.run_until_complete(main)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:649: in run_until_complete
python3.10-dnspython>     return future.result()
python3.10-dnspython> tests/test_async.py:337: in run
python3.10-dnspython>     return await dns.asyncquery.tls(q, address, timeout=2)
python3.10-dnspython> dns/asyncquery.py:344: in tls
python3.10-dnspython>     s = await backend.make_socket(af, socket.SOCK_STREAM, 0, stuple,
python3.10-dnspython> dns/_asyncio_backend.py:132: in make_socket
python3.10-dnspython>     (r, w) = await _maybe_wait_for(
python3.10-dnspython> dns/_asyncio_backend.py:50: in _maybe_wait_for
python3.10-dnspython>     return await asyncio.wait_for(awaitable, timeout)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/tasks.py:445: in wait_for
python3.10-dnspython>     return fut.result()
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/streams.py:48: in open_connection
python3.10-dnspython>     transport, _ = await loop.create_connection(
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:1097: in create_connection
python3.10-dnspython>     transport, protocol = await self._create_connection_transport(
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:1127: in _create_connection_transport
python3.10-dnspython>     await waiter
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/sslproto.py:534: in data_received
python3.10-dnspython>     ssldata, appdata = self._sslpipe.feed_ssldata(data)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/sslproto.py:188: in feed_ssldata
python3.10-dnspython>     self._sslobj.do_handshake()
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> self = <ssl.SSLObject object at 0x7ffff594ae00>
python3.10-dnspython>     def do_handshake(self):
python3.10-dnspython>         """Start the SSL/TLS handshake."""
python3.10-dnspython> >       self._sslobj.do_handshake()
python3.10-dnspython> E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:997)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:975: SSLCertVerificationError
python3.10-dnspython> ______________________ AsyncTests.testQueryTLSWithSocket _______________________
python3.10-dnspython> self = <tests.test_async.AsyncTests testMethod=testQueryTLSWithSocket>
python3.10-dnspython>     @unittest.skipIf(not _ssl_available, "SSL not available")
python3.10-dnspython>     def testQueryTLSWithSocket(self):
python3.10-dnspython>         for address in query_addresses:
python3.10-dnspython>             qname = dns.name.from_text('dns.google.')
python3.10-dnspython>             async def run():
python3.10-dnspython>                 ssl_context = ssl.create_default_context()
python3.10-dnspython>                 ssl_context.check_hostname = False
python3.10-dnspython>                 async with await self.backend.make_socket(
python3.10-dnspython>                         dns.inet.af_for_address(address),
python3.10-dnspython>                         socket.SOCK_STREAM, 0,
python3.10-dnspython>                         None,
python3.10-dnspython>                         (address, 853), 2,
python3.10-dnspython>                         ssl_context, None) as s:
python3.10-dnspython>                     # for basic coverage
python3.10-dnspython>                     await s.getsockname()
python3.10-dnspython>                     q = dns.message.make_query(qname, dns.rdatatype.A)
python3.10-dnspython>                     return await dns.asyncquery.tls(q, '8.8.8.8', sock=s,
python3.10-dnspython>                                                     timeout=2)
python3.10-dnspython> >           response = self.async_run(run)
python3.10-dnspython> tests/test_async.py:364:
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> tests/test_async.py:188: in async_run
python3.10-dnspython>     return runner(afunc())
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/runners.py:44: in run
python3.10-dnspython>     return loop.run_until_complete(main)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:649: in run_until_complete
python3.10-dnspython>     return future.result()
python3.10-dnspython> tests/test_async.py:353: in run
python3.10-dnspython>     async with await self.backend.make_socket(
python3.10-dnspython> dns/_asyncio_backend.py:132: in make_socket
python3.10-dnspython>     (r, w) = await _maybe_wait_for(
python3.10-dnspython> dns/_asyncio_backend.py:50: in _maybe_wait_for
python3.10-dnspython>     return await asyncio.wait_for(awaitable, timeout)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/tasks.py:445: in wait_for
python3.10-dnspython>     return fut.result()
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/streams.py:48: in open_connection
python3.10-dnspython>     transport, _ = await loop.create_connection(
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:1097: in create_connection
python3.10-dnspython>     transport, protocol = await self._create_connection_transport(
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/base_events.py:1127: in _create_connection_transport
python3.10-dnspython>     await waiter
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/sslproto.py:534: in data_received
python3.10-dnspython>     ssldata, appdata = self._sslpipe.feed_ssldata(data)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/asyncio/sslproto.py:188: in feed_ssldata
python3.10-dnspython>     self._sslobj.do_handshake()
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> self = <ssl.SSLObject object at 0x7ffff56a69e0>
python3.10-dnspython>     def do_handshake(self):
python3.10-dnspython>         """Start the SSL/TLS handshake."""
python3.10-dnspython> >       self._sslobj.do_handshake()
python3.10-dnspython> E       ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:997)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:975: SSLCertVerificationError
python3.10-dnspython> ___________________________ QueryTests.testQueryTLS ____________________________
python3.10-dnspython> self = <tests.test_query.QueryTests testMethod=testQueryTLS>
python3.10-dnspython>     def testQueryTLS(self):
python3.10-dnspython>         for address in query_addresses:
python3.10-dnspython>             qname = dns.name.from_text('dns.google.')
python3.10-dnspython>             q = dns.message.make_query(qname, dns.rdatatype.A)
python3.10-dnspython> >           response = dns.query.tls(q, address, timeout=2)
python3.10-dnspython> tests/test_query.py:137:
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> dns/query.py:867: in tls
python3.10-dnspython>     _tls_handshake(s, expiration)
python3.10-dnspython> dns/query.py:795: in _tls_handshake
python3.10-dnspython>     s.do_handshake()
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> self = <ssl.SSLSocket [closed] fd=-1, family=AddressFamily.AF_INET, type=SocketKind.SOCK_STREAM, proto=0>
python3.10-dnspython> block = False
python3.10-dnspython>     @_sslcopydoc
python3.10-dnspython>     def do_handshake(self, block=False):
python3.10-dnspython>         self._check_connected()
python3.10-dnspython>         timeout = self.gettimeout()
python3.10-dnspython>         try:
python3.10-dnspython>             if timeout == 0.0 and block:
python3.10-dnspython>                 self.settimeout(None)
python3.10-dnspython> >           self._sslobj.do_handshake()
python3.10-dnspython> E           ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:997)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:1342: SSLCertVerificationError
python3.10-dnspython> ______________________ QueryTests.testQueryTLSWithSocket _______________________
python3.10-dnspython> self = <tests.test_query.QueryTests testMethod=testQueryTLSWithSocket>
python3.10-dnspython>     @unittest.skipUnless(have_ssl, "No SSL support")
python3.10-dnspython>     def testQueryTLSWithSocket(self):
python3.10-dnspython>         for address in query_addresses:
python3.10-dnspython>             with socket.socket(dns.inet.af_for_address(address),
python3.10-dnspython>                                socket.SOCK_STREAM) as base_s:
python3.10-dnspython>                 ll = dns.inet.low_level_address_tuple((address, 853))
python3.10-dnspython>                 base_s.settimeout(2)
python3.10-dnspython>                 base_s.connect(ll)
python3.10-dnspython>                 ctx = ssl.create_default_context()
python3.10-dnspython> >               with ctx.wrap_socket(base_s, server_hostname='dns.google') as s:
python3.10-dnspython> tests/test_query.py:154:
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:513: in wrap_socket
python3.10-dnspython>     return self.sslsocket_class._create(
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:1071: in _create
python3.10-dnspython>     self.do_handshake()
python3.10-dnspython> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-dnspython> self = <ssl.SSLSocket [closed] fd=-1, family=AddressFamily.AF_INET, type=SocketKind.SOCK_STREAM, proto=0>
python3.10-dnspython> block = False
python3.10-dnspython>     @_sslcopydoc
python3.10-dnspython>     def do_handshake(self, block=False):
python3.10-dnspython>         self._check_connected()
python3.10-dnspython>         timeout = self.gettimeout()
python3.10-dnspython>         try:
python3.10-dnspython>             if timeout == 0.0 and block:
python3.10-dnspython>                 self.settimeout(None)
python3.10-dnspython> >           self._sslobj.do_handshake()
python3.10-dnspython> E           ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: unable to get local issuer certificate (_ssl.c:997)
python3.10-dnspython> /nix/store/z02lg5c3ls4swjh2alnnn0zlccvq6yg3-python3-3.10.9/lib/python3.10/ssl.py:1342: SSLCertVerificationError
python3.10-dnspython> =========================== short test summary info ============================
python3.10-dnspython> FAILED tests/test_async.py::AsyncTests::testQueryTLS - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_async.py::AsyncTests::testQueryTLSWithSocket - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_query.py::QueryTests::testQueryTLS - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> FAILED tests/test_query.py::QueryTests::testQueryTLSWithSocket - ssl.SSLCertVerificationError: [SSL: CERTIFICATE_VERIFY_FAILED] certificate ...
python3.10-dnspython> ========== 4 failed, 1104 passed, 83 skipped, 15 deselected in 2.29s ===========
python3.10-dnspython> /nix/store/3yfs41f4b60jya2gk6xikx4s97zsxjr0-stdenv-linux/setup: line 1573: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/c480k1ssidcvp9x1nh3yfqcl16y5m5l2-python3.10-dnspython-2.2.1.drv' failed with exit code 1
```
### Additional context

Just disabling the tests seems to work (see `fixedDnspython`).

It's odd that Python built without `enableOptimizations = true` doesn't have this problem.

### Notify maintainers

@gador

### Metadata
```console
[connorbaker@fedora:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9-200.fc37.x86_64, Fedora Linux, 37 (Workstation Edition), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.14.0pre20230208_ec78896`
 - channels(connorbaker): `"nixpkgs"`
 - nixpkgs: `/home/connorbaker/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215710
