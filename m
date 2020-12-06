From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Sun, 06 Dec 2020 21:22:36 +0000
Message-ID: <106074.c739566188@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-739566188
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this it works, but latex and pandoc are not optional anymore:

```
  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p)
    ++ [
    p.pandoc
    p.haskellPackages.pandoc-citeproc
    p.texlive.combined.scheme-medium
  ];
```
