From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: Allow fetching `Cargo.lock` from a different URL
Date: Thu, 13 Aug 2020 12:35:12 +0000
Message-ID: <95331.c673451331@nixpkgs.nixlore.dev>
In-Reply-To: <95331@nixpkgs.nixlore.dev>
References: <95331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95331#issuecomment-673451331
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I didn't try but I wouldn't expect this to work:
```nix
cargoPatches = [
  (fetchurl {
    url = "https://github.com/lu-zero/${pname}/releases/download/v${version}/Cargo.lock";
    sha256 = "0296187hsaxxmqhsrrva4qf313jwh3z08j1vxcbislxdq8xg32qb";
  })
];
```

It would require some abstraction like `fetchUrlAsPatch` or `fileToPatch` (to convert the file into a patch that adds the entire file).
