From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Sun, 29 Aug 2021 15:28:16 +0000
Message-ID: <135841.c907811418@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-907811418
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I've tried to integrate TCC into `nodePackages`, but there are two roadblocks:

- TCC needs dev dependencies to be avaiable to do its build, this could probably worked around by patching the `package.json`, but it feels very hacky.
- it seems that the way `nodePackages` is composed, it doesn't respect TCC's `package-lock.json`, so you end up with incompatible libraries / untested library combinations.

So unless I'm missing something obvious packaging, TCC apart from `nodePackages` seems to be the way to go. It seems I'm also not in uncharted territory here, because there are quite a few Node/Electron packages that go the same route:

```
% find . -name "node-packages.nix" | wc -l
25
```

Don't understand me wrong, I would be happy if integrating it into `nodePackages` works, but I really don't see how. :(
