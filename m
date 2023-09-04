From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Mon, 04 Sep 2023 05:16:42 +0000
Message-ID: <247245.c1704624969@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1704624969
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin so I just tried using cython_3 by adding this override:

```nix
    overrides = self: super: {
      pydantic = super.pydantic.overridePythonAttrs (old: {
        nativeBuildInputs = (builtins.filter (x: (x.pname or "") != "cython") old.nativeBuildInputs) ++ [
          self.cython_3
        ];
      });
    };
```

And it worked, but I also observed that no compilation took place. Looks like pydantic fallen back to the interpreted code.
