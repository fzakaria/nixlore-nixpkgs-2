From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Thu, 13 May 2021 11:14:54 +0000
Message-ID: <122607.c840490666@nixpkgs.nixlore.dev>
In-Reply-To: <122607@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#issuecomment-840490666
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `nix shell --pure` is far from pure. It has the complete stdenv available which includes many binaries.

You'd need to test with: 
```
export tar=$(which tar)
PATH= $tar -xf example.bz2
```
which results in:
```
tar (child): lbzip2: Cannot exec: No such file or directory
```
Nixpkgs is basically full of such undeclared dependencies. Also the way tests are executed in nixpkgs can never guarantee that the program will actually work in the end because the test environment also includes the stdenv which is not necessarily the case in production.

Theoretically we'd have to run all our builds and tests with an empty PATH to fix that problem permanently.
