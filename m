From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: tighten platforms
Date: Sat, 29 Apr 2023 08:47:39 +0000
Message-ID: <228712.c1528721443@nixpkgs.nixlore.dev>
In-Reply-To: <228712@nixpkgs.nixlore.dev>
References: <228712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228712#issuecomment-1528721443
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change looks reasonable to me, but can we somehow subtract the bad platforms instead of listing the good ones?

We can, but I don't think we should.  `badPlatforms` is good when you have a package that is generally portable, but for one reason or another is incompatible with a certain platform.  But for stuff like this, where the package needs architecture-specific code for every architecture it supports, it's better to list them explicitly, or we'll end up with false positives any time a new architecture is added to Nixpkgs, and false negatives (when a package is incorrectly marked as being unsupported on a platform) are a lot easier to spot than false positives.
