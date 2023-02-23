From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.jdk11.override { enableGnome2 = false; }`
Date: Thu, 23 Feb 2023 19:42:10 +0000
Message-ID: <217703.c1442330540@nixpkgs.nixlore.dev>
In-Reply-To: <217703@nixpkgs.nixlore.dev>
References: <217703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217703#issuecomment-1442330540
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
    jdk11-fixed = ((final.jdk11.override {
        # libIDL does not compile in cross-compile scenarios.
        enableGnome2 = false;
    }).overrideAttrs (old: with final; {
        # This might work if `autoconf` is put into `depsBuildBuild`? Didn’t test.
        AUTOCONF = "${autoconf}/bin/autoconf";
        nativeBuildInputs = old.nativeBuildInputs ++ [ which zip ];
        # Required by autoconf even though this isn't actually getting used AFAIK.
        depsBuildBuild = with buildPackages; [ stdenv.cc ];
        configureFlags = old.configureFlags
        ++ [ # Not sure if these are necessary, just makes builds take less time I think
            "--with-jtreg=no"
            "--disable-hotspot-gtest"
        ]
        # The important part, this avoids building a jdk for --build target.
        ++ lib.optional (buildPlatform != hostPlatform)
                        "--with-build-jdk=${buildPackages.jdk11}";
    }));
}
```

got it to cross-compile. Feel free to reuse with or without attribution if you're up to integrating this with nixpkgs somehow. Similar changes may be needed for the other JDKs.
