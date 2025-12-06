From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sat, 06 Dec 2025 00:25:43 +0000
Message-ID: <239198.c3619032382@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3619032382
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp @britter @dotlambda @Ma27 @provokateurin

Alright, this is my final straw. Since my last comment, I rebased this PR and disabled the option by default. I also slightly expanded the option description. Either you take this feature (potentially with some improvements), or I don't see a way to alter it so it suits you.

The remaining motivation for this PR is to avoid people needing to do something like the following:
```nix
    package = (pkgs.compressDrvWeb pkgs.nextcloud31 {}).overrideAttrs ({passthru, ...}: {
      passthru =
        passthru
        // {
          override = _: config.services.nextcloud.package;
        };
    });
```

and instead offer the same with a one-liner:
```nix
enableCompressedAssets = true;
```

@ofborg test nextcloud
