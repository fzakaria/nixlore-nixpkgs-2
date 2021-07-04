From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 04 Jul 2021 22:28:38 +0000
Message-ID: <119719.c873674539@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-873674539
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same test setup, I pretty much copied it from the added test in this PR but updated the domain.

It might have something to do with the way I added seafile and seahub to my channel. This is how the overlay looks:
```
channels: final: prev: {
  seafile-server = channels.seafile.seafile-server.overrideAttrs (cur: {
    src = prev.fetchFromGitHub {
      owner = "haiwen";
      repo = "seafile-server";
      rev = "v${cur.version}-server";
      sha256 = "sha256-OBv0oPLC2g6ApgD9lzj027nGHt7vOjlF88oeSmEPAdk=";
    };
  });

  python3 = prev.python3.override {
    packageOverrides = pfinal: pprev: {
      seahub = channels.seafile.python3.pkgs.seahub.override {
        python3Packages = (channels.seafile.python3.override {
          packageOverrides = _: _: {
            inherit (pfinal) seaserv;
          };
        }).pkgs;
      };
      seaserv = final.seafile-server;
    };
  };
}
```
`channels.seafile` is the nixpkgs branch from this PR.
