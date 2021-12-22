From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: add -full postfix when not minimal
Date: Wed, 22 Dec 2021 17:38:14 +0000
Message-ID: <151632.c999752537@nixpkgs.nixlore.dev>
In-Reply-To: <151632@nixpkgs.nixlore.dev>
References: <151632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151632#issuecomment-999752537
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make more sense to do it the other way around? I would assume the non-minimal coreutils are used more often

`coreutils` points to non full
```
coreutils =  callPackage ../tools/misc/coreutils { };
  coreutils-full = coreutils.override { minimal = false; };
  coreutils-prefixed = coreutils.override { withPrefix = true; singleBinary = false; };
```

Gh shows that only system-path uses full https://github.com/NixOS/nixpkgs/search?q=coreutils-full&type=
