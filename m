From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: fixing aarch64-darwin build
Date: Tue, 08 Nov 2022 10:46:39 +0000
Message-ID: <200156.c1307005710@nixpkgs.nixlore.dev>
In-Reply-To: <200156@nixpkgs.nixlore.dev>
References: <200156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200156#issuecomment-1307005710
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably because `gccStdenv` has this:

```
      # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
      # clang's internal assembler).
      extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
```

*If* the gcc assembler can't work on darwin, it seems like we would need to downgrade.
