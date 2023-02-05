From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: allow mostly-static builds targeting Darwin
Date: Sun, 05 Feb 2023 20:19:11 +0000
Message-ID: <214611.c1418255169@nixpkgs.nixlore.dev>
In-Reply-To: <214611@nixpkgs.nixlore.dev>
References: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611#issuecomment-1418255169
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently attempting to override builds on the basis that gcc actually discards `--static` on Darwin and thus produces dynamic binaries with static libraries, but I'm running into a bunch of infinite recursion errors.

My overlay for reference:
```nix
self: super:
{ stdenv = super.stdenv //
  { hostPlatform = super.stdenv.hostPlatform // { isStatic = true; };
    targetPlatform = super.stdenv.targetPlatform // { isStatic = true; };
  };
  targetPackages = super.targetPackages //
  { darwin = super.targetPackages.darwin //
    { LibsystemCross = super.targetPackages.darwin.Libsystem;
    };
  };
}
```
