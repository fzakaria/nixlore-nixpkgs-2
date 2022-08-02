From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Tue, 02 Aug 2022 19:52:19 +0000
Message-ID: <183983.c1203151265@nixpkgs.nixlore.dev>
In-Reply-To: <183983@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#issuecomment-1203151265
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests run well on my machine (aarch64-darwin). Not sure if this is the case on Hydra, though.

```nix
  checkInputs = lib.optionals (!stdenv.isDarwin) [
    xvfb-run
  ];

  checkPhase = ''
    runHook preCheck

    ${lib.optionalString (!stdenv.isDarwin) "xvfb-run -s '-screen 0 800x600x24'"} \
      meson test --print-errorlogs

    runHook postCheck
  '';
```
