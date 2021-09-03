From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Fri, 03 Sep 2021 09:35:21 +0000
Message-ID: <136453.c912402605@nixpkgs.nixlore.dev>
In-Reply-To: <136453@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#issuecomment-912402605
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry pick complete.

> I find it useful for reviewing a specific version bump. For instance, if it's a security release we may need to backport it.

Sure. I don't know how Nix handles this internally. If this just stays as a meta  data link this is probably fine. If it actually has some way of embedding changelog data in each package, it might be worth extracting the bit of changelog specific to the release. There is already a Makefile target for this:

```console
$ make sile-0.11.0.md
```

If there is no place to embed this then I guess it doesn't matter. Some distros have such things, some don't. Even the ones that do frequently don't make much use of them. In this case the rule exists to extract the changelog data for a release because it gets published in the GitHub Release description (linking to that is another option I suppose).
