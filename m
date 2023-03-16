From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 12:04:03 +0000
Message-ID: <221419.c1471830975@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471830975
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why it does not get set. It is expected to be set in `pkgs/stdenv/generic/setup.sh`:

```
pkgs/stdenv/generic/setup.sh:export SOURCE_DATE_EPOCH
pkgs/stdenv/generic/setup.sh:: "${SOURCE_DATE_EPOCH:=315532800}"
```

Maybe something clobbers the environment variable.
