From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iris-cli: init at 0.1
Date: Wed, 02 Aug 2023 12:02:00 +0000
Message-ID: <246726.c1662083426@nixpkgs.nixlore.dev>
In-Reply-To: <246726@nixpkgs.nixlore.dev>
References: <246726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246726#issuecomment-1662083426
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there are some parts of my package definition I prefer, such as:
```nix
  cmakeFlags = [] ++ lib.optionals stdenv.hostPlatform.isStatic [
    "-DLEXBOR_BUILD_TESTS=ON"
    "-DLEXBOR_BUILD_EXAMPLES=ON"
  ];
```

Instead of:
```nix
  buildPhase = ''
    cmake . -DLEXBOR_BUILD_TESTS=ON -DLEXBOR_BUILD_EXAMPLES=ON
    make
  '';
```
