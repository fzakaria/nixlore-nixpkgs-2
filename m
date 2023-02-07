From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubo-migrator: add migration from 12 to 13
Date: Tue, 07 Feb 2023 16:42:51 +0000
Message-ID: <209304.rc1098919807@nixpkgs.nixlore.dev>
In-Reply-To: <209304.rc1086548630@nixpkgs.nixlore.dev>
References: <209304@nixpkgs.nixlore.dev> <209304.rc1086548630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209304#discussion_r1098919807
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo-migrator/all-migrations.nix b/pkgs/applications/networking/kubo-migrator/all-migrations.nix
> @@ -23,8 +23,9 @@ let
>    };

just read my reviews ...

my patches from https://github.com/ipfs/fs-repo-migrations/pull/163 can be reduced to something like

```nix
{
  # fix build on go 1.17 and later: panic: qtls.ClientHelloInfo doesn't match
  # https://github.com/ipfs/fs-repo-migrations/pull/163
  patchPhase = ''
    substituteInPlace vendor/github.com/marten-seemann/qtls-go1-15/common.go \
      --replace \
        '"container/list"' \
        '"container/list"
        "context"' \
      --replace \
        'config *Config' \
        'config *Config
        ctx context.Context'
  '';
```

(i hope that go wont cry about the broken indents)
