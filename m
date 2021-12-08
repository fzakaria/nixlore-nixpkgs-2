From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-17_x: fix darwin build by backporting an upstream patch
Date: Wed, 08 Dec 2021 17:15:38 +0000
Message-ID: <149556.c989009726@nixpkgs.nixlore.dev>
In-Reply-To: <149556@nixpkgs.nixlore.dev>
References: <149556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149556#issuecomment-989009726
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nodejs/build/issues/2769 seems related to x86_64-darwin issues. Nixpkgs targets macOS 10.12, while nodejs 17 does not guarantee it will work:

```
[^7]: Our macOS x64 Binaries are compiled with 10.13 as a target.
    However there is no guarantee compiling on 10.13 will work as Xcode11 is
    required to compile.
```

* https://github.com/nodejs/node/commit/4d60ee8d1cbd6a74f690cbc65b87736374d635ac
