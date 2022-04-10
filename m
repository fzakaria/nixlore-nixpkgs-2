From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix flake check` fails for yarn packages
Date: Sun, 10 Apr 2022 00:32:49 +0000
Message-ID: <162528.c1094148595@nixpkgs.nixlore.dev>
In-Reply-To: <162528@nixpkgs.nixlore.dev>
References: <162528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162528#issuecomment-1094148595
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nix/issues/4265

simpler reproducer:
```
{
  outputs = { self, nixpkgs }: {
  checks = nixpkgs.lib.genAttrs ["x86_64-linux" "aarch64-linux"] (system:
    with nixpkgs.legacyPackages.${system}; {
      hello = import (writeText "hi" "hi");
    });
  };
}
```

This is due to IFD (import from derivation) being required to perform the evaluation. In some sense the error message is correct: you are unable to be certain that the flake evaluates on a aarch64-linux without performing a build on that architecture. This is a reason IFD can cause problems and should often be avoided. If you had an aarch64-linux builder in your `builders` option, then a build would be dispatched there and the result used to continue evaluation.
