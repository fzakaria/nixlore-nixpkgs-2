From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Tue, 28 Mar 2023 11:37:56 +0000
Message-ID: <222232.c1486705704@nixpkgs.nixlore.dev>
In-Reply-To: <222232@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#issuecomment-1486705704
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mwdomino, I think you need to add the following to resolve the darwin build failures

```nix

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.CoreFoundation
    darwin.apple_sdk.frameworks.Security
  ];
```
