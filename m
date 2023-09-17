From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix uboot build on some Allwinner sunxi platforms
Date: Sun, 17 Sep 2023 13:03:01 +0000
Message-ID: <252111.c1722472623@nixpkgs.nixlore.dev>
In-Reply-To: <252111@nixpkgs.nixlore.dev>
References: <252111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252111#issuecomment-1722472623
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

run also into this problem:
also linked to this issue: https://github.com/NixOS/nixpkgs/issues/240846

quick workaround as mentioned is:
```nix
pkgs.buildUBoot {
   # .....
    extraMakeFlags = [
       "SCP=/dev/null"
    ];
};
```

Had other device issues so I couldn't test well but booting was working.
tested on an `orange pi one plus`.
