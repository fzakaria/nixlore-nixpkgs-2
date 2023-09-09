From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardinal: 23.02 -> 23.07
Date: Sat, 09 Sep 2023 16:43:54 +0000
Message-ID: <253788.r1618671004@nixpkgs.nixlore.dev>
In-Reply-To: <253788@nixpkgs.nixlore.dev>
References: <253788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253788#pullrequestreview-1618671004
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!
Small nitpick:
This release adds a binary for CardinalMini, which also needs to be wrapped:
```nix

    wrapProgram $out/bin/CardinalMini \
    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libjack2 ]}
```
