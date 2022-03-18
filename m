From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.92.2 -> 0.95.0
Date: Fri, 18 Mar 2022 04:32:41 +0000
Message-ID: <164538.r913938937@nixpkgs.nixlore.dev>
In-Reply-To: <164538@nixpkgs.nixlore.dev>
References: <164538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164538#pullrequestreview-913938937
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per the upstream README, and [release notes](https://github.com/gohugoio/hugo/releases/tag/v0.95.0) Hugo now needs Go 1.18 to build. Our default for `buildGoModule` in Nixpkgs is currently 1.17, so this is probably why it fails to build.

I can get this to build on x86_64-linux if I change the  Hugo entry in `all-packages.nix` to:

```
  hugo = callPackage ../applications/misc/hugo { buildGoModule = buildGo118Module; };
```

(this seems to be the preferred way of overriding it)

Note that as of right now Go 1.18 is not in nixpkgs-unstable or nixos-unstable ([tracker](https://nixpk.gs/pr-tracker.html?pr=164292)), so you might end up building Go itself if you try this.
