From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mya: init at 1.0.0
Date: Fri, 30 Jun 2023 01:34:13 +0000
Message-ID: <240405.r1506330492@nixpkgs.nixlore.dev>
In-Reply-To: <240405@nixpkgs.nixlore.dev>
References: <240405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240405#pullrequestreview-1506330492
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Missed this the first time around, build seems to fail on Darwin due to the Makefile looking for `gcc` specifically. Though I can't test darwin, this might work:

```nix
  postPatch = ''
    substituteInPlace Makefile \
      --replace 'gcc' '${stdenv.cc.targetPrefix}cc'
  '';
```

If it can't be made to build, we should set `platforms = platforms.linux` so CI doesn't try to build it.
