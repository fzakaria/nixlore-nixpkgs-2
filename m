From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Tue, 04 May 2021 02:00:48 +0000
Message-ID: <121623.c831641762@nixpkgs.nixlore.dev>
In-Reply-To: <121623@nixpkgs.nixlore.dev>
References: <121623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623#issuecomment-831641762
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For wxgtk, can't we just override it with the patches from audacity instead of copying the whole definition?

That is a good idea, I'm just not sure how to apply it. Does this look good?
```nix
# https://github.com/wxWidgets/wxWidgets/compare/v3.1.3...audacity:audacity-fixes-3.1.3
patches = [
  (fetchpatch {
    url = "https://github.com/wxWidgets/wxWidgets/compare/v3.1.3...audacity:07e7d832c7a337aedba3537b90b2c98c4d8e2985.patch";
    sha256 = "047xl6hwfpwr6j7yxrkwh1akf7cjch3lnk4jnwq29sgdq8s5s2wi";
    name = "audacity_wxWidgets_fixes.patch";
  })
];
```
