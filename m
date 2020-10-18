From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.3.0 -> 1.4.0
Date: Sun, 18 Oct 2020 19:26:51 +0000
Message-ID: <100646.c711403631@nixpkgs.nixlore.dev>
In-Reply-To: <100646@nixpkgs.nixlore.dev>
References: <100646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100646#issuecomment-711403631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why the build fails with this error on one of my machine and if it is related to this PR. If it is unrelated I am going to open an issue.
```
=================================== FAILURES ===================================
_ test_hashlib_scrypt_api[pleaseletmein-SodiumChloride-1048576-8-1-64-21 01 cb 9b 6a 51 1a ae ad db be 09 cf 70 f8 81ec 56 8d 57 4a 2f fd 4d ab e5 ee 98 20 ad aa 478e 56 fd 8f 4b a5 d0 9f fa 1c 6d 92 7c 40 f4 c
337 30 40 49 e8 a9 52 fb cb f4 5c 6f a7 7a 41 a4] _

password = b'pleaseletmein', salt = b'SodiumChloride', n = 1048576, r = 8, p = 1
dklen = 64
expected = b'21 01 cb 9b 6a 51 1a ae ad db be 09 cf 70 f8 81ec 56 8d 57 4a 2f fd 4d ab e5 ee 98 20 ad aa 478e 56 fd 8f 4b a5 d0 9f fa 1c 6d 92 7c 40 f4 c337 30 40 49 e8 a9 52 fb cb f4 5c 6f a7 7a 41 a4'

    @pytest.mark.skipif(not nacl.hashlib.SCRYPT_AVAILABLE,
                        reason="Requires full build of libsodium")
    @pytest.mark.parametrize(('password', 'salt', 'n', 'r', 'p',
                              'dklen', 'expected'),
                             RFC_7914_VECTORS)
    def test_hashlib_scrypt_api(password, salt, n, r, p, dklen, expected):
        _exp = unhexlify(expected.replace(b" ", b""))
        dgst = nacl.hashlib.scrypt(password, salt=salt, n=n, r=r, p=p,
>                                  dklen=dklen, maxmem=2 * (1024 ** 3))

tests/test_hashlib_scrypt.py:92:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/zjc62k8lv0s7q5fqmwbwv4ijdyw7hg1y-python3.7-pynacl-1.4.0/lib/python3.7/site-packages/nacl/hashlib.py:126: in scrypt
    password, salt, n, r, p, maxmem=maxmem, dklen=dklen)
/nix/store/zjc62k8lv0s7q5fqmwbwv4ijdyw7hg1y-python3.7-pynacl-1.4.0/lib/python3.7/site-packages/nacl/bindings/crypto_pwhash.py:281: in crypto_pwhash_scryptsalsa208sha256_ll
    raising=exc.RuntimeError)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
cond = False, args = ('Unexpected failure in key derivation',), kwds = {}
_CHK_UNEXP = 'check_condition() got an unexpected keyword argument {0}'
raising = <class 'nacl.exceptions.RuntimeError'>

    def ensure(cond, *args, **kwds):
        """
        Return if a condition is true, otherwise raise a caller-configurable
        :py:class:`Exception`
        :param bool cond: the condition to be checked
        :param sequence args: the arguments to be passed to the exception's
                              constructor
        The only accepted named parameter is `raising` used to configure the
        exception to be raised if `cond` is not `True`
        """
        _CHK_UNEXP = 'check_condition() got an unexpected keyword argument {0}'

        raising = kwds.pop('raising', AssertionError)
        if kwds:
            raise TypeError(_CHK_UNEXP.format(repr(kwds.popitem()[0])))

        if cond is True:
            return
>       raise raising(*args)
E       nacl.exceptions.RuntimeError: Unexpected failure in key derivation

/nix/store/zjc62k8lv0s7q5fqmwbwv4ijdyw7hg1y-python3.7-pynacl-1.4.0/lib/python3.7/site-packages/nacl/exceptions.py:81: RuntimeError
=========================== short test summary info ============================
FAILED tests/test_hashlib_scrypt.py::test_hashlib_scrypt_api[pleaseletmein-SodiumChloride-1048576-8-1-64-21 01 cb 9b 6a 51 1a ae ad db be 09 cf 70 f8 81ec 56 8d 57 4a 2f fd 4d ab e5 ee 98 20 ad aa 478e 56 fd 8f
 4b a5 d0 9f fa 1c 6d 92 7c 40 f4 c337 30 40 49 e8 a9 52 fb cb f4 5c 6f a7 7a 41 a4]
================= 1 failed, 4635 passed, 10 skipped in 24.57s ==================
builder for '/nix/store/n9kfmwbw8cxff3lgv6kqlqlycgh1ry4z-python3.7-pynacl-1.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/53hb1nscxqzrikdym0j4asv9q6dv0937-python3.7-paramiko-2.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i5r3w43mmyfhrqgppv4lpaksa6lsih10-python3.7-ansible-2.9.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3zd457w5qnan9rd63pkjf048sv2rldny-python3.7-ansible-lint-4.3.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3zd457w5qnan9rd63pkjf048sv2rldny-python3.7-ansible-lint-4.3.5.drv' failed
```
