From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: Expose generic builder
Date: Tue, 17 May 2022 12:50:45 +0000
Message-ID: <173390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173390
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to maintain a repository of ruby versions. To avoid duplicating
all the ruby compilation code, I've exposed two functions `rubyVersion`
and `rubyGenericBuilder`, which can be used in an overlay to build any
past or current ruby version. I don't know if this is the right way to
go. It feels awkward to me to put those helper functions at the top
level, so I'm looking for suggestions on how to accomplish this.

An example overlay:
```nix
self: super:

{
  ruby_2_7_6 = super.rubyGenericBuilder {
    version = super.rubyVersion "2" "7" "6" "";
    sha256 = "042xrdk7hsv4072bayz3f8ffqh61i8zlhvck10nfshllq063n877";
  };

  ruby_3_1_2 = super.rubyGenericBuilder {
    version = super.rubyVersion "3" "1" "2" "";
    sha256 = "0gm84ipk6mrfw94852w5h7xxk2lqrxjbnlwb88svf0lz70933131";
  };
}
```

This is my first attempt to contribute to Nix, so I appreciate the
feedback :) Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173390
base-commit: 13d3fc8f69ec1c6c5462406cde8ad4a7e01c0414
