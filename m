From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Tue, 13 Dec 2022 19:28:59 +0000
Message-ID: <205770.c1349582710@nixpkgs.nixlore.dev>
In-Reply-To: <205770@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#issuecomment-1349582710
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Fair point, yeah the `finalAttrs` pattern unfortunately doesn't handle this very well. I wish something like https://github.com/NixOS/rfcs/pull/84 was implemented, that could make this work very nicely

I do want to point out though that the `finalAttrs` pattern with `version` does allow overrides to be a bit simpler (though using the essentially-internal `outputHash`):

```nix
overrideAttrs (finalAttrs: {
  version = "some-version";
  src = finalAttrs.overrideAttrs (old: {
    outputHash = "...";
  }
}
```

Compared to the traditional, requiring the fields to be repeated

```nix
overrideAttrs (finalAttrs: rec {
  version = "some-version";
  src = pkgs.fetchFromGitHub {
    owner = "...";
    repo = version;
    rev = "...";
    sha256 = "...";
  }
}
```
