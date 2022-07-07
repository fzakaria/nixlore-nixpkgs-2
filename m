From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: use buildGoModule
Date: Thu, 07 Jul 2022 00:32:37 +0000
Message-ID: <176200.c1176888199@nixpkgs.nixlore.dev>
In-Reply-To: <176200@nixpkgs.nixlore.dev>
References: <176200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176200#issuecomment-1176888199
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions?

Try something like:
```
  nativeBuildInputs = [ makeWrapper ];
```

```
    wrapProgram $out/bin/git-town \
        --prefix PATH : ${lib.makeBinPath [ git ]}
```
