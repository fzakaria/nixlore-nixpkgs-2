From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Tue, 15 Nov 2022 19:32:39 +0000
Message-ID: <155851.c1315774429@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1315774429
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I read the python infrastructure in nixpkgs. Now what I'm thinking to do is to make secondary systems optional via overlays. So that we can still keep the fasls in /nix/store.

```nix
{

# Instead of:
sbcl-with-foo-and-bar = sbcl.withPackages (ps: [ ps.foo ps.bar_slash_baz ]);

# Use overlays:
sbcl' = sbcl.override {
  packageOverlays = self: super: {
    bar = super.bar.overrideLispAttrs (old: {
      systems = old.systems ++ [ "bar/baz" ];
    });
  };
};
sbcl-with-foo-and-bar = sbcl'.withPackages (ps: [ ps.foo ps.bar ]);

}
```
