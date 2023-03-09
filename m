From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Thu, 09 Mar 2023 23:25:11 +0000
Message-ID: <220160.c1462969848@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1462969848
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm wrong. It was another commit in the same PR that causes the issue.

I deleted
```
    "-DCMAKE_INSTALL_BINDIR=bin"
    "-DCMAKE_INSTALL_LIBDIR=lib"
    "-DCMAKE_INSTALL_INCLUDEDIR=include"
```
from `cmakeFlags`, thinking they had been default, but the default was always `"$out/{bin,lib,include}"`.

Sorry for the trouble.

@veprbl But what's the original purpose for us to set these? Won't they overlap with the flags added by the setup hook of CMake?
