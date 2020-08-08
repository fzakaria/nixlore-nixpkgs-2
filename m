From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Sat, 08 Aug 2020 13:04:23 +0000
Message-ID: <93469.c670926901@nixpkgs.nixlore.dev>
In-Reply-To: <93469@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#issuecomment-670926901
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Mh I get it. But I don't like disabling tests when they could be easily run. How about this:

```nix
    src = pkgs.fetchFromGitHub {
      owner = "danfran";
      repo = drv.pname;
      rev = "v${drv.version}";
      sha256 = "16a7q2nz0k0z96yyyc9s5pblxaznb9mqj94k8md2a51f36f1vaw4";
    }
```

By using `drv.version` we guarantee to use the corresponding source to the Hackage release. If upstream forgets to create the tag, we get notified. We won't get notified when upstream fixes https://github.com/danfran/hcoord/issues/9, but the tests would still run and we won't get notified either when using `dontCheck`.
