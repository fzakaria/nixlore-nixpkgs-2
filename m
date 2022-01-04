From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 23:44:45 +0000
Message-ID: <153432.c1005257159@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#issuecomment-1005257159
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.cherrypy` still consistently fails for me on macos 10.15:
```
>           pytest.fail(msg)
E           Failed: unclosed <ssl.SSLSocket fd=11, family=AddressFamily.AF_UNIX, type=SocketKind.SOCK_STREAM, proto=0>

cheroot/test/test_ssl.py:568: Failed
```
```
FAILED cheroot/test/test_ssl.py::test_ssl_env[VerifyMode.CERT_NONE-False-builtin]
FAILED cheroot/test/test_ssl.py::test_ssl_env[VerifyMode.CERT_NONE-True-builtin]
FAILED cheroot/test/test_ssl.py::test_ssl_env[VerifyMode.CERT_OPTIONAL-False-builtin]
FAILED cheroot/test/test_ssl.py::test_ssl_env[VerifyMode.CERT_REQUIRED-True-builtin]
```
Whereas `python39Packages.cherrypy` passes. Weird.
