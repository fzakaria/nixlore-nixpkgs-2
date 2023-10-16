From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.sourceSubdirs: init
Date: Mon, 16 Oct 2023 18:33:53 +0000
Message-ID: <234297.c1765066147@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1765066147
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.fileset.unions` is [now merged](https://github.com/NixOS/nixpkgs/pull/255025#discussion_r1325782567), so this is now supported:

```nix
lib.fileset.toSource {
  root = ./.;
  fileset = lib.fileset.unions [
    ./host/rootfs
    ./scripts
  ];
}
```
