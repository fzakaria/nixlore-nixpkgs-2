From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 09:57:42 +0000
Message-ID: <167971.c1093842346@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093842346
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pycurl-7.43.0.6` builds fine (using nix-shell)

`pycurl-7.45.1` on unstable fails with:
```
builder for '/nix/store/z95037pm13nbfmqnixy1npgbap1a1zs9-python3.9-pycurl-7.45.1.drv' failed with exit code 1;
       last 10 log lines:
       > test_post_with_null_byte passed 1 out of the required 1 times. Success!
       >
       > ===End Flaky Test Report===
       > =========================== short test summary info ============================
       > FAILED tests/cadata_test.py::CaCertsTest::test_request_with_verifypeer - pycu...
       > FAILED tests/certinfo_test.py::CertinfoTest::test_getinfo_raw_certinfo - pycu...
       > FAILED tests/certinfo_test.py::CertinfoTest::test_request_with_certinfo - pyc...
       > FAILED tests/certinfo_test.py::CertinfoTest::test_request_without_certinfo - ...
```
It seems it has something to do with the recent update of openssl:
```
=================================== FAILURES ===================================
___________________ CaCertsTest.test_request_with_verifypeer ___________________

self = <tests.cadata_test.CaCertsTest testMethod=test_request_with_verifypeer>

    @util.only_ssl_backends('openssl')
    def test_request_with_verifypeer(self):
        with open(os.path.join(os.path.dirname(__file__), 'certs', 'ca.crt'), 'rb') as stream:
            cadata = stream.read().decode('ASCII')
        self.curl.setopt(pycurl.URL, 'https://localhost:8384/success')
        sio = util.BytesIO()
        self.curl.set_ca_certs(cadata)
        self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
        # self signed certificate, but ca cert should be loaded
        self.curl.setopt(pycurl.SSL_VERIFYPEER, 1)
>       self.curl.perform()
E       pycurl.error: (27, '')

tests/cadata_test.py:31: error
____________________ CertinfoTest.test_getinfo_raw_certinfo ____________________

self = <tests.certinfo_test.CertinfoTest testMethod=test_getinfo_raw_certinfo>

    @util.min_libcurl(7, 19, 1)
    @util.only_ssl
    def test_getinfo_raw_certinfo(self):
        # CURLOPT_CERTINFO only works with OpenSSL
        if 'openssl' not in pycurl.version.lower():
            raise unittest.SkipTest('libcurl does not use openssl')

        self.curl.setopt(pycurl.URL, 'https://localhost:8383/success')
        sio = util.BytesIO()
        self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
        self.curl.setopt(pycurl.OPT_CERTINFO, 1)
        # self signed certificate
        self.curl.setopt(pycurl.SSL_VERIFYPEER, 0)
>       self.curl.perform()
E       pycurl.error: (27, '')

tests/certinfo_test.py:82: error
___________________ CertinfoTest.test_request_with_certinfo ____________________


self = <tests.certinfo_test.CertinfoTest testMethod=test_request_with_certinfo>

    @util.min_libcurl(7, 19, 1)
    @util.only_ssl
    def test_request_with_certinfo(self):
        # CURLOPT_CERTINFO only works with OpenSSL
        if 'openssl' not in pycurl.version.lower():
            raise unittest.SkipTest('libcurl does not use openssl')

        self.curl.setopt(pycurl.URL, 'https://localhost:8383/success')
        sio = util.BytesIO()
        self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
        self.curl.setopt(pycurl.OPT_CERTINFO, 1)
        # self signed certificate
        self.curl.setopt(pycurl.SSL_VERIFYPEER, 0)
>       self.curl.perform()
E       pycurl.error: (27, '')

tests/certinfo_test.py:54: error
__________________ CertinfoTest.test_request_without_certinfo __________________

self = <tests.certinfo_test.CertinfoTest testMethod=test_request_without_certinfo>

    @util.min_libcurl(7, 19, 1)
    @util.only_ssl
    def test_request_without_certinfo(self):
        self.curl.setopt(pycurl.URL, 'https://localhost:8383/success')
        sio = util.BytesIO()
        self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
        # self signed certificate
        self.curl.setopt(pycurl.SSL_VERIFYPEER, 0)
>       self.curl.perform()
E       pycurl.error: (27, '')

tests/certinfo_test.py:34: error
```
