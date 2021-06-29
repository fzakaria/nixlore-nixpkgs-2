From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT doesn't compile on Big Sur but the binary cache works
Date: Tue, 29 Jun 2021 22:02:24 +0000
Message-ID: <128576.c870948702@nixpkgs.nixlore.dev>
In-Reply-To: <128576@nixpkgs.nixlore.dev>
References: <128576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128576#issuecomment-870948702
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put some of your changes to [an overlay](https://github.com/umd-lhcb/root-curated/blob/master/nix/overlay.nix) and it now is compiling fine on Big Sur. Many Thanks!

BTW, how'd I override the `apple_sdk` attribute for the `darwin` package? I tried the following:
```nix
final: prev:

{
  darwin = prev.darwin // { 
    apple_sdk_10_12 = prev.callPackage ./apple-sdk {
      inherit (prev.buildPackages.darwin) print-reexports;
      inherit (prev.darwin) darwin-stubs;
    };
  };
  root = prev.callPackage ./root {
    python = final.python3;
    inherit (final.darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
    noSplash = true;
  };
}

```

But `nix` still complains about `CoreSymbolication` not found.
