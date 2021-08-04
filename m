From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/boot-media: soft-force entire fs layout
Date: Wed, 04 Aug 2021 17:35:51 +0000
Message-ID: <132583.c892843777@nixpkgs.nixlore.dev>
In-Reply-To: <132583@nixpkgs.nixlore.dev>
References: <132583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132583#issuecomment-892843777
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we use mkOverride 60 for everything, don't we get the same conflicting issue as in the beginning?

For the time being, I see three layers of desired merge behaviour. Two of them are user facing:

- User facing are:
  - just values (the default)
  - `mkForce` ("I know what I'm doing")

- Not user facing is `mkImageMediaOverride`

`mkImageMediaOverride` is a conceptualization aid for the designers of `nixpkgs`'s image media to express that they want to override any eventual default user facing values, because they depend on the contracts that such overrides provide for any specific medium.

By making use of this concept, designers avoid forcing users into non-semantic uses of `mkDefault` (to work around conflicting values), while at the same time conserve their ability to make _semantic_ use of `mkForce` (by not using it instead).
