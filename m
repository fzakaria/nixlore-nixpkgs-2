From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 18:29:46 +0000
Message-ID: <100066.c706592029@nixpkgs.nixlore.dev>
In-Reply-To: <100066@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#issuecomment-706592029
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar this now allows overriding with a full `fetchFromGitLab`, or whatever you want. Versions can also be overriden with `kicadVersion` or `libVersion`. For example, this is how I'm using it:

```nix
final: prev:

{
  kicad-unstable = (prev.kicad-unstable.override {
    srcs = {
      kicadVersion = "2020-10-08";
      kicad = prev.fetchFromGitLab {
        group = "kicad";
        owner = "code";
        repo = "kicad";
        rev = "fd22fe8e374ce71d57e9f683ba996651aa69fa4e";
        sha256 = "sha256-F8qugru/jU3DgZSpQXQhRGNFSk0ybFRkpyWb7HAGBdc=";
      };
    };
  });
}
```

Let me know what you think.
