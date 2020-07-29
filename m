From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_f?= =?utf-8?q?ixed-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Wed, 29 Jul 2020 23:02:57 +0000
Message-ID: <94198.c665973922@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198#issuecomment-665973922
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a problem with the proposed `lib.recursiveUpdateDrvs` is if fetchers become overridable then I'd actually want to be able to say

```nix
lib.recursiveUpdateFoo hello {
  version = "2.9";
  src.sha256 = "…";
}
```

as something that expands to

```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = super.src.override {
    sha256 = "…";
  };
})
```

So I'll sit on that thought for a while; it's orthogonal to this PR anyway.
