From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Tue, 08 Feb 2022 15:35:07 +0000
Message-ID: <158018.c1032741437@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1032741437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the time user would want to do something like
```nix
hello = (prev.hello.overrideAttrs (oldAttrs: {
  version = "1.2.3";
  src = oldAttrs.src.override {
    sha256 = "<something>";
  };
});
```
which will not work unless the package also uses https://github.com/NixOS/nixpkgs/pull/119942 (if this change is compatible with that) or the user also updates `url`. So I would prefer if the example showed that use case to reduce potential confusion.

~~I am also curious if this will have a performance impact.~~ **Edit:** should be fine now that it is opt-in.

cc @roberth @edolstra
