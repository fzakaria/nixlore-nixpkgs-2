From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.signedjson: fix build
Date: Mon, 26 Apr 2021 12:19:01 +0000
Message-ID: <120669.c826789867@nixpkgs.nixlore.dev>
In-Reply-To: <120669@nixpkgs.nixlore.dev>
References: <120669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120669#issuecomment-826789867
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the build outputs this, so tests seem to be already running:
```
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing signedjson.egg-info/PKG-INFO
writing dependency_links to signedjson.egg-info/dependency_links.txt
writing requirements to signedjson.egg-info/requires.txt
writing top-level names to signedjson.egg-info/top_level.txt
reading manifest file 'signedjson.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching '.idea'
writing manifest file 'signedjson.egg-info/SOURCES.txt'
running build_ext
test_sign_and_verify (tests.test_sign.JsonSignTestCase) ... ok
test_signature_ids (tests.test_sign.JsonSignTestCase) ... ok
test_verify_fail (tests.test_sign.JsonSignTestCase) ... ok
test_verify_fail_no_signature_for_alice (tests.test_sign.JsonSignTestCase) ... ok
test_verify_fail_no_signatures (tests.test_sign.JsonSignTestCase) ... ok
test_verify_fail_not_base64 (tests.test_sign.JsonSignTestCase) ... ok
test_sign_minimal (tests.test_known_key.KnownKeyTestCase) ... /build/signedjson-1.1.1/tests/test_known_key.py:44: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(
ok
test_sign_with_data (tests.test_known_key.KnownKeyTestCase) ... ok
test_ed25519 (tests.test_key.AlgorithmSupportedTestCase) ... ok
test_unsupported (tests.test_key.AlgorithmSupportedTestCase) ... ok
test_decode (tests.test_key.DecodeTestCase) ... /build/signedjson-1.1.1/tests/test_key.py:38: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(decoded_key.alg, "ed25519")
ok
test_decode_invalid_base64 (tests.test_key.DecodeTestCase) ... ok
test_decode_invalid_key (tests.test_key.DecodeTestCase) ... ok
test_decode_signing_invalid_algorithm (tests.test_key.DecodeTestCase) ... ok
test_decode_verify_invalid_algorithm (tests.test_key.DecodeTestCase) ... ok
test_decode_verify_key (tests.test_key.DecodeTestCase) ... ok
test_decode_verify_key_invalid_algorithm (tests.test_key.DecodeTestCase) ... ok
test_decode_verify_key_invalid_base64 (tests.test_key.DecodeTestCase) ... ok
test_decode_verify_key_invalid_key (tests.test_key.DecodeTestCase) ... ok
test_read_keys (tests.test_key.DecodeTestCase) ... ok
test_read_old_keys (tests.test_key.DecodeTestCase) ... ok
test_write_signing_keys (tests.test_key.DecodeTestCase) ... ok
test_generate_key (tests.test_key.GenerateTestCase) ... ok

----------------------------------------------------------------------
Ran 23 tests in 0.004s

OK
Finished executing setuptoolsCheckPhase
/nix/store/gii0lg0hmsgi9zn9w2p1sz0x3wls18i5-python3.8-signedjson-1.1.1
```
