From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add forSystems
Date: Fri, 06 May 2022 21:40:11 +0000
Message-ID: <171864.c1120027066@nixpkgs.nixlore.dev>
In-Reply-To: <171864@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864#issuecomment-1120027066
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Currently all of our https://github.com/NixOS/templates contain the following boiler plate:

```
      # System types to support.
      supportedSystems = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];

      # Helper function to generate an attrset '{ x86_64-linux = f "x86_64-linux"; ... }'.
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;

      # Nixpkgs instantiated for supported system types.
      nixpkgsFor = forAllSystems (system: import nixpkgs { inherit system; });
```

But if we merge this, we would be able to reduce it to this:
```
    forAllSystems = 
      nixpkgs.lib.forSystems
      [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]
      nixpkgs;
```
