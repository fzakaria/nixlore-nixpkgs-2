From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Mon, 24 Jan 2022 15:31:14 +0000
Message-ID: <156510.c1020224541@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1020224541
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's going on on Darwin here, and can't easily test:

```
dyld: Library not loaded: /nix/store/clah9rfx20050m0zzxb6vx5rhvbw6h1l-openssl-1.1.1m//libssl.1.1.dylib
  Referenced from: /nix/store/dcdghl6bzj4ivzbijpai4ajnsk4zxkxw-sigtool-0.1.2/bin/sigtool
  Reason: image not found
/nix/store/h61zncqwg7hgiav2qdsxizicmhss0scl-signing-utils: line 24: 44491 Abort trap: 6           /nix/store/dcdghl6bzj4ivzbijpai4ajnsk4zxkxw-sigtool-0.1.2/bin/sigtool --file "$file" check-requires-signature
Unexpected exit status from sigtool: 134
builder for '/nix/store/jp0vsywkdkfcq933jhq97fxinbv5z7q5-python3-minimal-3.9.10.drv' failed with exit code 1
```
