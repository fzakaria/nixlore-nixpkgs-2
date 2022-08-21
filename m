From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Sun, 21 Aug 2022 23:26:07 +0000
Message-ID: <187636.c1221642730@nixpkgs.nixlore.dev>
In-Reply-To: <187636@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#issuecomment-1221642730
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS 12.5 with Nix 2.8.1 and commit `4cfaf206adb833ac497945cb42b60fa6bd5970dd`, but you said this is to be expected?

pyopenssl failure log
```
============================= test session starts ==============================
platform darwin -- Python 3.10.6, pytest-7.1.2, pluggy-1.0.0
OpenSSL: b'OpenSSL 1.1.1q  5 Jul 2022'
cryptography: 37.0.4
rootdir: /private/tmp/nix-build-python3.10-pyopenssl-22.0.0.drv-0/pyOpenSSL-22.0.0, configfile: setup.cfg, testpaths: tests
plugins: flaky-3.7.0
collected 526 items / 9 deselected / 517 selected                              

tests/test_crypto.py ................................................... [  9%]
........................................................................ [ 23%]
........................................................................ [ 37%]
........................................................................ [ 51%]
...............                                                          [ 54%]
tests/test_debug.py .                                                    [ 54%]
tests/test_rand.py ....                                                  [ 55%]
tests/test_ssl.py ...............................................FF..... [ 65%]
.......F.F.......................................................s...... [ 79%]
........................................................................ [ 93%]
...............................                                          [ 99%]
tests/test_util.py .                                                     [100%]

=================================== FAILURES ===================================
_____________________ TestContext.test_set_keylog_callback _____________________

self = <tests.test_ssl.TestContext object at 0x1029c7610>

    @pytest.mark.skipif(
        not getattr(_lib, "Cryptography_HAS_KEYLOG", None),
        reason="SSL_CTX_set_keylog_callback unavailable",
    )
    def test_set_keylog_callback(self):
        """
        `Context.set_keylog_callback` accepts a callable which will be
        invoked when key material is generated or received.
        """
        called = []
    
        def keylog(conn, line):
            called.append((conn, line))
    
        server_context = Context(TLSv1_2_METHOD)
        server_context.set_keylog_callback(keylog)
        server_context.use_certificate(
            load_certificate(FILETYPE_PEM, root_cert_pem)
        )
        server_context.use_privatekey(
            load_privatekey(FILETYPE_PEM, root_key_pem)
        )
    
        client_context = Context(SSLv23_METHOD)
    
        self._handshake_test(server_context, client_context)
    
>       assert called
E       assert []

tests/test_ssl.py:1054: AssertionError
______________________ TestContext.test_set_proto_version ______________________

self = <tests.test_ssl.TestContext object at 0x1029edae0>

    def test_set_proto_version(self):
        if OP_NO_TLSv1_3 is None:
            high_version = TLS1_2_VERSION
            low_version = TLS1_1_VERSION
        else:
            high_version = TLS1_3_VERSION
            low_version = TLS1_2_VERSION
    
        server_context = Context(TLS_METHOD)
        server_context.use_certificate(
            load_certificate(FILETYPE_PEM, root_cert_pem)
        )
        server_context.use_privatekey(
            load_privatekey(FILETYPE_PEM, root_key_pem)
        )
        server_context.set_min_proto_version(high_version)
    
        client_context = Context(TLS_METHOD)
        client_context.set_max_proto_version(low_version)
    
>       with pytest.raises(Error, match="unsupported protocol"):
E       Failed: DID NOT RAISE <class 'OpenSSL.SSL.Error'>

tests/test_ssl.py:1078: Failed
________________ TestContext.test_set_verify_callback_exception ________________

self = <tests.test_ssl.TestContext object at 0x1035502e0>

    def test_set_verify_callback_exception(self):
        """
        If the verify callback passed to `Context.set_verify` raises an
        exception, verification fails and the exception is propagated to the
        caller of `Connection.do_handshake`.
        """
        serverContext = Context(TLSv1_2_METHOD)
        serverContext.use_privatekey(
            load_privatekey(FILETYPE_PEM, root_key_pem)
        )
        serverContext.use_certificate(
            load_certificate(FILETYPE_PEM, root_cert_pem)
        )
    
        clientContext = Context(TLSv1_2_METHOD)
    
        def verify_callback(*args):
            raise Exception("silly verify failure")
    
        clientContext.set_verify(VERIFY_PEER, verify_callback)
    
>       with pytest.raises(Exception) as exc:
E       Failed: DID NOT RAISE <class 'Exception'>

tests/test_ssl.py:1430: Failed
_______________ TestContext.test_set_verify_default_callback[1] ________________

self = <tests.test_ssl.TestContext object at 0x1035506a0>, mode = 1

    @pytest.mark.parametrize("mode", [SSL.VERIFY_PEER, SSL.VERIFY_NONE])
    def test_set_verify_default_callback(self, mode):
        """
        If the verify callback is omitted, the preverify value is used.
        """
        serverContext = Context(TLSv1_2_METHOD)
        serverContext.use_privatekey(
            load_privatekey(FILETYPE_PEM, root_key_pem)
        )
        serverContext.use_certificate(
            load_certificate(FILETYPE_PEM, root_cert_pem)
        )
    
        clientContext = Context(TLSv1_2_METHOD)
        clientContext.set_verify(mode, None)
    
        if mode == SSL.VERIFY_PEER:
>           with pytest.raises(Exception) as exc:
E           Failed: DID NOT RAISE <class 'Exception'>

tests/test_ssl.py:1497: Failed
=============================== warnings summary ===============================
../../../../nix/store/4x9h2x4llx2lzgv9dh5wvrk3awz2k375-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252
  /nix/store/4x9h2x4llx2lzgv9dh5wvrk3awz2k375-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/config/__init__.py:1252: PytestConfigWarning: Unknown config option: strict
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

tests/test_crypto.py:39
  /private/tmp/nix-build-python3.10-pyopenssl-22.0.0.drv-0/pyOpenSSL-22.0.0/tests/test_crypto.py:39: DeprecationWarning: PKCS#7 support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    from OpenSSL.crypto import PKCS7, load_pkcs7_data

tests/test_crypto.py:40
  /private/tmp/nix-build-python3.10-pyopenssl-22.0.0.drv-0/pyOpenSSL-22.0.0/tests/test_crypto.py:40: DeprecationWarning: PKCS#12 support in pyOpenSSL is deprecated. You should use the APIs in cryptography.
    from OpenSSL.crypto import PKCS12, load_pkcs12

tests/test_crypto.py::TestCRL::test_export_md5_digest
  /nix/store/4x9h2x4llx2lzgv9dh5wvrk3awz2k375-python3.10-pytest-7.1.2/lib/python3.10/site-packages/_pytest/python.py:192: PytestRemovedIn8Warning: Passing None has been deprecated.
  See https://docs.pytest.org/en/latest/how-to/capture-warnings.html#additional-use-cases-of-warnings-in-tests for alternatives in common use cases.
    result = testfunction(**testargs)

tests/test_ssl.py::TestContext::test_set_cipher_list[hello world:AES128-SHA1]
  /private/tmp/nix-build-python3.10-pyopenssl-22.0.0.drv-0/pyOpenSSL-22.0.0/tests/test_ssl.py:509: DeprecationWarning: str for cipher_list is no longer accepted, use bytes
    context.set_cipher_list(cipher_string)

tests/test_ssl.py::TestConnection::test_client_set_session
  /private/tmp/nix-build-python3.10-pyopenssl-22.0.0.drv-0/pyOpenSSL-22.0.0/tests/test_ssl.py:2686: DeprecationWarning: str for buf is no longer accepted, use bytes
    ctx.set_session_id("unity-test")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
===Flaky Test Report===

test_gmtime_adj_notBefore passed 1 out of the required 1 times. Success!
test_gmtime_adj_notAfter passed 1 out of the required 1 times. Success!
test_set_cipher_list_no_cipher_match passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED tests/test_ssl.py::TestContext::test_set_keylog_callback - assert []
FAILED tests/test_ssl.py::TestContext::test_set_proto_version - Failed: DID N...
FAILED tests/test_ssl.py::TestContext::test_set_verify_callback_exception - F...
FAILED tests/test_ssl.py::TestContext::test_set_verify_default_callback[1] - ...
====== 4 failed, 512 passed, 1 skipped, 9 deselected, 6 warnings in 2.37s ======
error: builder for '/nix/store/gizmi40jq6x7bza747v16vx5baf719jx-python3.10-pyopenssl-22.0.0.drv' failed with exit code 1;
```
