From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matrix-synapse: matrix-synapse-shared-secret-auth receives unexpected argument
Date: Fri, 18 Feb 2022 00:54:59 +0000
Message-ID: <160526.c1043686904@nixpkgs.nixlore.dev>
In-Reply-To: <160526@nixpkgs.nixlore.dev>
References: <160526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160526#issuecomment-1043686904
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue with hotfix: https://github.com/devture/matrix-synapse-shared-secret-auth/issues/16

Hotfix can be applied like this:
```nix

    (self: super: {
      matrix-shared-secret-auth =
        super.matrix-synapse.plugins.matrix-synapse-shared-secret-auth.overrideAttrs
        (o: rec {
          version = "2.0.2";
          src = self.fetchFromGitHub {
            owner = "devture";
            repo = "matrix-synapse-shared-secret-auth";
            rev = version;
            hash = "sha256-qzXKwTEOMtdvsxoU3Xh3vQyhK+Q18LfkeSts7EyDIXE=";
          };
          patches = [ ./ssap.patch ];
        });
    })
```

Note that you'll have to use `pkgs.matrix-shared-secret-auth` with this overlay.
