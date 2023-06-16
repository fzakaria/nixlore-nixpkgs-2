From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: allow not overriding ca bundle
Date: Fri, 16 Jun 2023 14:46:56 +0000
Message-ID: <238091.c1594815849@nixpkgs.nixlore.dev>
In-Reply-To: <238091@nixpkgs.nixlore.dev>
References: <238091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238091#issuecomment-1594815849
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed but have not verified that this is an error that pyopenssl is passing straight from openssl
```
[nix-shell:~]$ python3
Python 3.10.11 (main, Apr  4 2023, 22:10:32) [GCC 12.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pem
>>> import certifi
>>> from twisted.internet.ssl import Certificate, optionsForClientTLS, trustRootFromCertificates
>>> certpath = certifi.where()
>>> certs = pem.parse_file(certpath)
>>> for cert in certs:
...   Certificate.loadPEM(str(cert))
...
<Certificate Subject=b'ACCVRAIZ1' Issuer=b'ACCVRAIZ1'>
Traceback (most recent call last):
  File "<stdin>", line 2, in <module>
  File "/nix/store/f7217dwq4h2xhcbdbqv7sdlsfi136n9b-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/internet/_sslverify.py", line 473, in loadPEM
    return Class.load(data, crypto.FILETYPE_PEM)
  File "/nix/store/f7217dwq4h2xhcbdbqv7sdlsfi136n9b-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/internet/_sslverify.py", line 452, in load
    return Class(crypto.load_certificate(format, requestData), *args)
  File "/nix/store/0196pzrm9by8b16kw8328mkb8zggdirb-python3.10-pyopenssl-23.1.1/lib/python3.10/site-packages/OpenSSL/crypto.py", line 2029, in load_certificate
    _raise_current_error()
  File "/nix/store/0196pzrm9by8b16kw8328mkb8zggdirb-python3.10-pyopenssl-23.1.1/lib/python3.10/site-packages/OpenSSL/_util.py", line 57, in exception_from_error_queue
    raise exception_type(errors)
OpenSSL.crypto.Error: [('PEM routines', '', 'no start line')]
>>>
```
