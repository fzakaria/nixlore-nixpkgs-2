From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 06 Feb 2021 18:43:02 +0000
Message-ID: <105026.c774522788@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-774522788
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a high chance I'm missing something (see https://github.com/NixOS/nixpkgs/pull/108590#discussion_r570750629), but doing the following makes on top of previously mentioned changes makes `darwin.system_cmds` compile on `aarch64-darwin`:

* https://github.com/bobrik/nixpkgs/commit/52d7824d55e74b9196a5aef076ef6468cadd5894

I was looking into it as it seems like a prerequisite for Go on arm64, but it's also broken on `aarch64-linux`:

* https://github.com/NixOS/nixpkgs/pull/27651#discussion_r548756637

Personally I have the following in my local overlay to unblock myself:

```nix
self: super: {
  # ... unrelated stuff here ...

  go = (super.srcOnly {
    name = "go-1.16-rc1";
    src = super.fetchurl {
      url = "https://golang.org/dl/go1.16rc1.darwin-${
          if super.stdenv.isAarch64 then "arm64" else "amd64"
        }.tar.gz";
      sha256 = if super.stdenv.isAarch64 then
        "1p9l9qrh5x06jw19bnyfz8hfq6fisxzhc39cq6gwg4xcvn7gxq7m"
      else
        "0w9pya51a63lvr10riacb0nz1jkx5x5ml2011yyj20v73cihn1kw";
    };
  }).overrideAttrs (attrs: rec {
    CGO_ENABLED = 1;
    GOARCH = if super.stdenv.isAarch64 then "arm64" else "amd64";
    GOOS = super.stdenv.targetPlatform.parsed.kernel.name;
    GO386 = 387;

    dontStrip = true;

    phases = attrs.phases ++ [ "fixupPhase" ];
    depsTargetTargetPropagated = [ super.darwin.apple_sdk.frameworks.Security ];
    propagatedBuildInputs = [ super.xcbuild ];
  });

  buildGoModule = super.buildGoModule.override { go = self.go; };

  buildGoPackage = super.buildGoPackage.override { go = self.go; };
}
```

But we'll need a proper way to address this once Go 1.16 is out [later this month](https://github.com/golang/go/milestone/145). This includes getting off `gcc8Stdenv`, which is probably no longer necessary (and has slim chances of ever working on `aarch64-darwin`).
