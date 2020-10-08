From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ability to override kicad-unstable version
Date: Thu, 08 Oct 2020 19:32:32 +0000
Message-ID: <100045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100045
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to override the commit used for kicad unstable without redefining the entire kicad build expression. I attempted to do this via an overlay, like:

```nix
final: prev:

{
  kicad-unstable = (prev.kicad-unstable.override {}).overrideAttrs (old: {
    version = "2020-10-08";

    src = prev.fetchFromGitLab {
      group = "kicad";
      owner = "code";
      repo = "kicad";
      rev = "fd22fe8e374ce71d57e9f683ba996651aa69fa4e";
      sha256 = "sha256-F8qugru/jU3DgZSpQXQhRGNFSk0ybFRkpyWb7HAGBdc=";
    };
  });
}
```

But, this still uses the version specified in [versions.nix](https://github.com/NixOS/nixpkgs/blob/3a84452a6e32131110f6094945b49443b59fa849/pkgs/applications/science/electronics/kicad/versions.nix). The reason seems to be because of [this line](https://github.com/NixOS/nixpkgs/blob/3a84452a6e32131110f6094945b49443b59fa849/pkgs/applications/science/electronics/kicad/default.nix#L102) and surrounding context. Basically, the build expression is mostly taken from [base.nix](https://github.com/NixOS/nixpkgs/blob/3a84452a6e32131110f6094945b49443b59fa849/pkgs/applications/science/electronics/kicad/base.nix) (this inherits the version info from versions.nix) and then the binaries are wrapped. Long story short, I don't see any way to override the commit used without overriding a fair number of attributes.

I could create a PR updating the unstable version in versions.nix, but this means that I can't use an overlay while I wait for the PR. More importantly though, this doesn't help me if I want to use a version that isn't the latest version.

@evils is there a way that makes sense to you to change this build expression such that a specific kicad version can be used with the above overlay?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100045
