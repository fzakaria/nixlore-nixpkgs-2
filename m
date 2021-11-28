From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.requests-toolbelt fails tests: expired certificate
Date: Sun, 28 Nov 2021 22:03:23 +0000
Message-ID: <147776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147776
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to build `python3Packages.requests-toolbelt` on `master` or `staging` (on `master` `--rebuild` is needed to avoid caching) falls as:
```
$ nix build -f. python3Packages.requests-toolbelt --rebuild -L
...
python3.9-requests-toolbelt> =================================== FAILURES ===================================
python3.9-requests-toolbelt> ________________________ TestX509Adapter.test_x509_der _________________________
python3.9-requests-toolbelt> self = <tests.test_x509_adapter.TestX509Adapter testMethod=test_x509_der>
python3.9-requests-toolbelt>     @pytest.mark.skipif(not REQUESTS_SUPPORTS_SSL_CONTEXT,
python3.9-requests-toolbelt>                     reason="Requires Requests v2.12.0 or later")
python3.9-requests-toolbelt>     def test_x509_der(self):
python3.9-requests-toolbelt>         p12 = load_pkcs12(self.pkcs12_data, self.pkcs12_password_bytes)
python3.9-requests-toolbelt>         cert_bytes = p12.get_certificate().to_cryptography().public_bytes(Encoding.DER)
python3.9-requests-toolbelt>         pk_bytes = p12.get_privatekey().to_cryptography_key().private_bytes(Encoding.DER, PrivateFormat.PKCS8, NoEncryption())
python3.9-requests-toolbelt> >       adapter = X509Adapter(max_retries=3, cert_bytes=cert_bytes, pk_bytes=pk_bytes, encoding=Encoding.DER)
python3.9-requests-toolbelt> tests/test_x509_adapter.py:55:
python3.9-requests-toolbelt> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:106: in __init__
python3.9-requests-toolbelt>     self.ssl_context = create_ssl_context(cert_bytes, pk_bytes,
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:174: in create_ssl_context
python3.9-requests-toolbelt>     check_cert_dates(cert)
python3.9-requests-toolbelt> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-requests-toolbelt> cert = <Certificate(subject=<Name(C=US,ST=State,L=City,CN=Thunderous Bandit)>, ...)>
python3.9-requests-toolbelt>     def check_cert_dates(cert):
python3.9-requests-toolbelt>         """Verify that the supplied client cert is not invalid."""
python3.9-requests-toolbelt>         now = datetime.utcnow()
python3.9-requests-toolbelt>         if cert.not_valid_after < now or cert.not_valid_before > now:
python3.9-requests-toolbelt> >           raise ValueError('Client certificate expired: Not After: '
python3.9-requests-toolbelt>                              '{0:%Y-%m-%d %H:%M:%SZ} '
python3.9-requests-toolbelt>                              'Not Before: {1:%Y-%m-%d %H:%M:%SZ}'
python3.9-requests-toolbelt>                              .format(cert.not_valid_after, cert.not_valid_before))
python3.9-requests-toolbelt> E           ValueError: Client certificate expired: Not After: 2021-11-27 15:28:58Z Not Before: 2018-11-28 15:28:58Z
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:136: ValueError
python3.9-requests-toolbelt> ________________________ TestX509Adapter.test_x509_pem _________________________
python3.9-requests-toolbelt> self = <tests.test_x509_adapter.TestX509Adapter testMethod=test_x509_pem>
python3.9-requests-toolbelt>     @pytest.mark.skipif(not REQUESTS_SUPPORTS_SSL_CONTEXT,
python3.9-requests-toolbelt>                     reason="Requires Requests v2.12.0 or later")
python3.9-requests-toolbelt>     def test_x509_pem(self):
python3.9-requests-toolbelt>         p12 = load_pkcs12(self.pkcs12_data, self.pkcs12_password_bytes)
python3.9-requests-toolbelt>         cert_bytes = p12.get_certificate().to_cryptography().public_bytes(Encoding.PEM)
python3.9-requests-toolbelt>         pk_bytes = p12.get_privatekey().\
python3.9-requests-toolbelt>                        to_cryptography_key().\
python3.9-requests-toolbelt>                        private_bytes(Encoding.PEM, PrivateFormat.PKCS8,
python3.9-requests-toolbelt>                                      BestAvailableEncryption(self.pkcs12_password_bytes))
python3.9-requests-toolbelt> >       adapter = X509Adapter(max_retries=3, cert_bytes=cert_bytes,
python3.9-requests-toolbelt>                               pk_bytes=pk_bytes, password=self.pkcs12_password_bytes)
python3.9-requests-toolbelt> tests/test_x509_adapter.py:39:
python3.9-requests-toolbelt> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:106: in __init__
python3.9-requests-toolbelt>     self.ssl_context = create_ssl_context(cert_bytes, pk_bytes,
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:174: in create_ssl_context
python3.9-requests-toolbelt>     check_cert_dates(cert)
python3.9-requests-toolbelt> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-requests-toolbelt> cert = <Certificate(subject=<Name(C=US,ST=State,L=City,CN=Thunderous Bandit)>, ...)>
python3.9-requests-toolbelt>     def check_cert_dates(cert):
python3.9-requests-toolbelt>         """Verify that the supplied client cert is not invalid."""
python3.9-requests-toolbelt>         now = datetime.utcnow()
python3.9-requests-toolbelt>         if cert.not_valid_after < now or cert.not_valid_before > now:
python3.9-requests-toolbelt> >           raise ValueError('Client certificate expired: Not After: '
python3.9-requests-toolbelt>                              '{0:%Y-%m-%d %H:%M:%SZ} '
python3.9-requests-toolbelt>                              'Not Before: {1:%Y-%m-%d %H:%M:%SZ}'
python3.9-requests-toolbelt>                              .format(cert.not_valid_after, cert.not_valid_before))
python3.9-requests-toolbelt> E           ValueError: Client certificate expired: Not After: 2021-11-27 15:28:58Z Not Before: 2018-11-28 15:28:58Z
python3.9-requests-toolbelt> requests_toolbelt/adapters/x509.py:136: ValueError
python3.9-requests-toolbelt> =============================== warnings summary ===============================
```
### Notify maintainers
@matthiasbeyer

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.requests-toolbelt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147776
