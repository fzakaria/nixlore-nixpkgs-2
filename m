From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: Add postInstall option
Date: Sat, 29 May 2021 22:22:23 +0000
Message-ID: <123469.c850907405@nixpkgs.nixlore.dev>
In-Reply-To: <123469@nixpkgs.nixlore.dev>
References: <123469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123469#issuecomment-850907405
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just opened #124906, which exposes the unrwapped version as a parameter. This means you change could be applied in an overlay, like:

```
self: super: {
  quartus-prime-lite = super.quartus-prime-lite.override {
    unwrapped = super.quartus-prime-lite.unwrapped.overrideAttrs (o: {
      buildCommand = o.buildCommand + ''
        rm -r $out/nios2eds/bin/gnu
        find $out/modelsim_ase/altera/{verilog,vhdl}/* ! -name src ! -path '*twentynm*' -delete
      '';
    });
  };
}
```

Would this be sufficient for your use-case? I think that other PR has the approach of being a bit more general, because it allows other attributes of the package to be overridden as well, at the expense of slightly more code.
