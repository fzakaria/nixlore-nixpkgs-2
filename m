From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.sourceSubdirs: init
Date: Mon, 29 May 2023 19:12:55 +0000
Message-ID: <234297.c1567441571@nixpkgs.nixlore.dev>
In-Reply-To: <234297@nixpkgs.nixlore.dev>
References: <234297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234297#issuecomment-1567441571
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you take a look at the file set combinators in #222981 (the best start is [here](https://github.com/tweag/nixpkgs/blob/file-sets/doc/functions/fileset.section.md) and the reference it links to starting [here](https://github.com/tweag/nixpkgs/blob/file-sets/lib/fileset.nix#L422))? That functionality is very widely applicable and composable. In particular it would be equivalent to

```nix
with lib.fileset;
unions [
  ./one/directory
  ./another/directory
]
```

Or if you want to also import it into the store:
```nix
with lib.fileset;
importToStore {
  entryPoint = ./.;
  fileset = unions [
    ./one/directory
    ./another/directory
  ];
}
```

It would be great to get feedback if this works for your use case. Or if you're seeing a problem with this interface.
