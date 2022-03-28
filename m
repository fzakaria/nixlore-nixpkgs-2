From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.81.0 -> 7.82.0
Date: Mon, 28 Mar 2022 10:07:46 +0000
Message-ID: <163280.c1080455688@nixpkgs.nixlore.dev>
In-Reply-To: <163280@nixpkgs.nixlore.dev>
References: <163280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163280#issuecomment-1080455688
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says  a4bb1d210d0d5f58feea1872321f56a7b186793a `curl: 7.81.0 -> 7.82.0` broke `python3Packages.pycurl` in `staging` and `staging-next`:
```
$ nix build -f. -L python3Packages.pycurl
...
python3.9-pycurl> =================================== FAILURES ===================================
python3.9-pycurl> ___________________ CaCertsTest.test_request_with_verifypeer ___________________
python3.9-pycurl> self = <tests.cadata_test.CaCertsTest testMethod=test_request_with_verifypeer>
python3.9-pycurl>     @util.only_ssl_backends('openssl')
python3.9-pycurl>     def test_request_with_verifypeer(self):
python3.9-pycurl>         with open(os.path.join(os.path.dirname(__file__), 'certs', 'ca.crt'), 'rb') as stream:
python3.9-pycurl>             cadata = stream.read().decode('ASCII')
python3.9-pycurl>         self.curl.setopt(pycurl.URL, 'https://localhost:8384/success')
python3.9-pycurl>         sio = util.BytesIO()
python3.9-pycurl>         self.curl.set_ca_certs(cadata)
python3.9-pycurl>         self.curl.setopt(pycurl.WRITEFUNCTION, sio.write)
python3.9-pycurl>         # self signed certificate, but ca cert should be loaded
python3.9-pycurl>         self.curl.setopt(pycurl.SSL_VERIFYPEER, 1)
python3.9-pycurl> >       self.curl.perform()
python3.9-pycurl> E       pycurl.error: (27, '')
python3.9-pycurl> tests/cadata_test.py:31: error
...
python3.9-pycurl> =========================== short test summary info ============================
python3.9-pycurl> FAILED tests/cadata_test.py::CaCertsTest::test_request_with_verifypeer - pycu...
python3.9-pycurl> FAILED tests/certinfo_test.py::CertinfoTest::test_getinfo_raw_certinfo - pycu...
python3.9-pycurl> FAILED tests/certinfo_test.py::CertinfoTest::test_request_with_certinfo - pyc...
python3.9-pycurl> FAILED tests/certinfo_test.py::CertinfoTest::test_request_without_certinfo - ...
```
