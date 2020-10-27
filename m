From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trezor: make udev rules dependency linux-only
Date: Tue, 27 Oct 2020 13:22:19 +0000
Message-ID: <101847.r517694827@nixpkgs.nixlore.dev>
In-Reply-To: <101847@nixpkgs.nixlore.dev>
References: <101847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101847#pullrequestreview-517694827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is missing ``hardeningDisable = [ "strictoverflow" ];`` for darwin because of many
```
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang++ -Wno-unused-result -Wsign-compare -Wunreachable-code -DNDEBUG -g -fwrapv -O3 -Wall -I. -I../src -I/nix/store/65gmh01007csxmd6bbkvas8zkhlw0k7n-python3-3.8.6/include/python3.8 -c google/protobuf/pyext/descriptor_pool.cc -o build/temp.macosx-10.9-x86_64-3.8/google/protobuf/pyext/descriptor_pool.o -Wno-write-strings -Wno-invalid-offsetof -Wno-sign-compare -Wno-unused-variable -std=c++11 -Wno-shorten-64-to-32 -Wno-deprecated-register -Wno-shorten-64-to-32
```

but otherwise it builds.
