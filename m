From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obitools3: fix build on aarch64 + formatting
Date: Sun, 31 Oct 2021 17:23:14 +0000
Message-ID: <137636.c955760139@nixpkgs.nixlore.dev>
In-Reply-To: <137636@nixpkgs.nixlore.dev>
References: <137636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137636#issuecomment-955760139
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please use substituteInPlace

```
    postPatch = lib.optionalString stdenv.isAarch64 ''
      substituteInPlace setup.py \
        --replace "-msse2" ""
    '';
```
