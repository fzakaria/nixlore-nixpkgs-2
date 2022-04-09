From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sat, 09 Apr 2022 08:16:04 +0000
Message-ID: <147307.c1093800255@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1093800255
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing the errors:
```
FAILED tests/test_servefile.py::test_https - requests.exceptions.ConnectionEr...
FAILED tests/test_servefile.py::test_https_big_download - requests.exceptions...
```
Platform is x86_64 linux. 

These fail for aarch64-linux:
```
FAILED tests/test_servefile.py::test_redirect_and_download - requests.excepti...
FAILED tests/test_servefile.py::test_specify_port - requests.exceptions.Conne...
FAILED tests/test_servefile.py::test_big_download - requests.exceptions.Conne...
FAILED tests/test_servefile.py::test_upload - requests.exceptions.ConnectionE...
FAILED tests/test_servefile.py::test_upload_size_limit - requests.exceptions....
FAILED tests/test_servefile.py::test_https - requests.exceptions.ConnectionEr...
FAILED tests/test_servefile.py::test_https_big_download - requests.exceptions...
```
No failed tests on aarch64-darwin.

I'd suggest, you disable those tests either generally, or specifically for those platforms.
