From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tworld2: init at 2.2.0
Date: Tue, 21 Dec 2021 19:35:21 +0000
Message-ID: <151575.r837803078@nixpkgs.nixlore.dev>
In-Reply-To: <151575@nixpkgs.nixlore.dev>
References: <151575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151575#pullrequestreview-837803078
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You can simplify away all the `postConfigure` and `installPhase` code by setting the correct `makeFlags`:

```nix
  makeFlags = [
    "bindir=${placeholder "out"}/bin"
    "sharedir=${placeholder "out"}/share"
    "mandir=${placeholder "out"}/share/man/en"
  ]; 
```

And please set `enableParallelBuilding = true;` to speed up build times abit.
