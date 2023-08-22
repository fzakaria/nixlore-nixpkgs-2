From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailscale: 1.46.1 -> 1.48.1
Date: Tue, 22 Aug 2023 16:40:53 +0000
Message-ID: <250648.r1589898831@nixpkgs.nixlore.dev>
In-Reply-To: <250648@nixpkgs.nixlore.dev>
References: <250648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250648#pullrequestreview-1589898831
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very nice. Welcome aboard @mfrw 

One nitpick is we typically swap out the go version within `all-packages.nix`

I believe the benefit of doing this is it's easier to see all the packages not using default `buildGoModule` in one place when updating but I don't have much of a preference myself

so the bit like this `tailscale = callPackage ../xyz { };` would become something like this

```
tailscale = callPackage ../xyz {
  buildGoModule = buildGo121Module;
};
```

(close approximations)
