From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't require ellipsis in NixOS module definitions.
Date: Mon, 11 Sep 2023 11:47:33 +0000
Message-ID: <254212.r1619804197@nixpkgs.nixlore.dev>
In-Reply-To: <254212@nixpkgs.nixlore.dev>
References: <254212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254212#pullrequestreview-1619804197
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> is a breaking change

That's correct and I don't see the benefit of doing this.

Even with more function reflection info, I don't believe we should do this.
Reflection/introspection make programs divert from normal language semantics, so it should only be used as a last resort, such as to _avoid_ breaking changes and help users migrate their code. For example https://github.com/NixOS/nix/pull/8908/commits/e9e1897a63ecbcb589b31af3d8da1bef5dadc09d

Even in these cases, users should be migrated off the weird behavior to something that fits within normal language semantics, e.g. with a deprecation warning.
