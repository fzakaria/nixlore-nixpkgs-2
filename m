From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dterm: init at 0.5
Date: Tue, 21 Jun 2022 03:54:12 +0000
Message-ID: <178361.c1161225855@nixpkgs.nixlore.dev>
In-Reply-To: <178361@nixpkgs.nixlore.dev>
References: <178361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178361#issuecomment-1161225855
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please patch the Makefile so it doesn't use a hardcoded `gcc` anymore, that should fix the Darwin failure.

```nix
postPatch = ''
  substituteInPlace Makefile \
    --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
'';
```
