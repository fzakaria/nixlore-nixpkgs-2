From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Wed, 05 May 2021 01:21:45 +0000
Message-ID: <97378.c832355903@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832355903
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth The problem is that there's no naming of these values defined. To do this you'd have to e.g. extend the definition of `attrsOf` to support something like
```nix
attrsOf {
  metaName = "myName";
  elemType = ...;
}
```

This would then allow you to access `myName` with
```nix
{ names, ... }: {
  result = names.myName;
}
```

I'm also not convinced that this specific PR is a good idea, but I'm also not sure how else it could be done nicer.
