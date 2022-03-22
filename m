From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 22 Mar 2022 11:37:31 +0000
Message-ID: <156533.c1075069645@nixpkgs.nixlore.dev>
In-Reply-To: <156533@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1075069645
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be feasible for option trees (like `options.foo.bar.baz = mkOption { ... }`) to just be desugared to submodules (like `options.foo = mkOption { type = submodule { options.bar = mkOption { type = submodule { options.baz = mkOption { ... }; }; }; }; }`) and in the process cleaning up the code thinking

Today pennae said on IRC:

> submodules merge at the level of their type in the hierarchy, so that assignment also contains an enable value

and it struck me that such a refactoring probably increases strictness by merging attrsets too soon.

I don't think this insight affects this PR itself, because while it makes the introduction of submodules in existing option trees more feasible, it is not this change but those introductions that cause the increased strictness.

Perhaps a better solution would be to treat bare submodules as option trees with a prefix. This eliminates the extra strictness caused by bare submodule introductions.
