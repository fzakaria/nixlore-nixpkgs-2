From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_stdenv.mkDerivation:_Support_argument_being_a_f?= =?utf-8?q?ixed-point_function_(self:_{_=E2=80=A6_})_instead_of_rec_{_?= =?utf-8?q?=E2=80=A6_}?=
Date: Wed, 05 Aug 2020 18:20:56 +0000
Message-ID: <94198.c669358922@nixpkgs.nixlore.dev>
In-Reply-To: <94198@nixpkgs.nixlore.dev>
References: <94198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94198#issuecomment-669358922
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou I don't know what you mean. The new derivation inherits the `src` attribute from the original, only overriding the `outputHash`. The whole point of this change is the `src` attribute from the original will now pick up the overridden `version`.

With this PR, this code

```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = super.src.overrideAttrs (_: {
    outputHash = "19qy37gkasc4csb1d3bdiz9snn8mir2p3aj0jgzmfv0r2hi7mfzc";
  });
})
```

produces the exact same resulting derivation as this code

```nix
hello.overrideAttrs (super: {
  version = "2.9";
  src = fetchurl {
    url = "mirror://gnu/hello/hello-2.9.tar.gz";
    sha256 = "19qy37gkasc4csb1d3bdiz9snn8mir2p3aj0jgzmfv0r2hi7mfzc";
  };
  meta = super.meta // {
    changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v2.9";
  };
})
```

but it's a lot less code and doesn't require repeating information from the original derivation such as the URL.
