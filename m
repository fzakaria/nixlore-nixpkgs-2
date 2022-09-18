From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sun, 18 Sep 2022 14:21:12 +0000
Message-ID: <191628.c1250319040@nixpkgs.nixlore.dev>
In-Reply-To: <191628@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#issuecomment-1250319040
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding to `postPatch`

```
  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
    substituteInPlace scripts/ocsp-stapling2.test \
      --replace '"linux-gnu"' '"linux-musl"'
  '';
```

fixes the tests on musl.
