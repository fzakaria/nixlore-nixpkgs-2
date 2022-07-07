From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Thu, 07 Jul 2022 12:58:52 +0000
Message-ID: <154238.r1031532298@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#pullrequestreview-1031532298
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the wrapper is fine, it doesn't matter much since the build is short, but it's a fairly common pattern in nixpkgs already.

Regarding the module, I think it's not needed, because the same thing can be achieved with just a

```nix
{
  systemPackages = [
    (pkgs.minigalaxy.override { withWine = false; })
  ];
}
```

I guess it's not as well documented then, but the `.override` pattern is fairly well-established.

@nickjanus Are you available to address this soon? Otherwise someone else could make these changes in a separate PR.
