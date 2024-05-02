From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 02 May 2024 09:05:22 +0000
Message-ID: <251706.c2089956126@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2089956126
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the repositories for ibus are google/mozc and fcitx5 are fcitx/mozc.
> Therefore, each pull request is completely unrelated and does not affect each other.

But this PR also proposes introducing a new derivation `mozc`

```nix
mozc = qt6Packages.callPackage ../development/libraries/mozc { };
```

which packages google/mozc and having `fcitx5-mozc` depend on this `mozc`?

The derivation for the proposed [mozc](https://github.com/NixOS/nixpkgs/blob/c5332be4dd090286a6fcd029d40040c8d0d3e68a/pkgs/development/libraries/mozc/default.nix) seems essentially the same as [ibus-mozc](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix), the only differences being the `bazelTargets` and the ut dictionary. The hash instabilities were also observed (and solved?) in https://github.com/NixOS/nixpkgs/pull/282148.

It seems possible to expose one `mozc` derivation packaging google/mozc and use this for both `ibus-engines.mozc` and `fcitx5-mozc` to prevent redundancy and simplify maintenance. If this is not possible, I apologize for the noise.
