From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Wed, 09 Feb 2022 11:04:51 +0000
Message-ID: <158018.c1033639687@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1033639687
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeOverridable` by default would be the nicest solution. You can measure the cost of your original `makeOverridable`-by-default solution by changing the PR back to that and opening "Evaluation Performance Report" in the commit statuses. It's available after ofborg eval completes. That will give you a table with stats. The cpu time is too noisy, but the memory ones are good. `gc-totalBytes` is a reasonable proxy for time. `gc-heapSize` is the final heap size, but with a lot of rounding. I don't recall seeing an increment of less than 16MB or 0.07%.

If the impact is not acceptable, I agree we should document the current solution. @lilyball's example can be eta-reduced and the unused `rec` must be removed to avoid confusion. (In fact `rec` should be removed from the language, subjectively)

```nix
{
  tk869 = (pkgs.tk-8_6.override {
    fetchurl = lib.makeOverridable fetchurl;
  }).overrideAttrs (self: {
    src = self.src.override { sha256 = "1d7bfkxpacy33w5nahf73lkwxqpff44w1jplg7i2gmwgiaawvjwg"; };
  });
}
```

Furthermore, it may be possible to write a helper function that takes care of the general pattern, detecting the fetchers used reflectively, but that may be an abstraction that is too fragile; not sure.
