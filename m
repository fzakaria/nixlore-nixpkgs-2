From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Mon, 13 Sep 2021 15:51:24 +0000
Message-ID: <135905.c918330887@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-918330887
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That test fails on macOS 11.1+ and as far as I can tell it has been broken forever, including the current DMD in nixpkgs.

Perhaps we should mark darwin as a bad platform then?

```nix
{
  # ...
  meta = {
    # ...
    badPlatforms = lib.platforms.darwin; # https://issues.dlang.org/show_bug.cgi?id=21919
  };
}
```

Or alternatively we should mark the package as conditionally as broken (not sure which is more appropriate)?

```nix
{
  # ...
  meta = {
    # ...
    # Broken on macOS 11.1+ until https://issues.dlang.org/show_bug.cgi?id=21919 is fixed:
    broken = stdenv.hostPlatform.isDarwin ||
      stdenv.targetPlatform.isDarwin;  
  };
}
```
(I didn't mark as broken if `stdenv.buildPlatform.isDarwin`, as the compiler doesn't use fibers, so building the package itself should be ok.)

(It would be better if we could mark as broken only for specific macOS versions.)
