From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: better error when trying to order submodules and optionTypes
Date: Fri, 08 Jul 2022 13:02:58 +0000
Message-ID: <180701.c1178965410@nixpkgs.nixlore.dev>
In-Reply-To: <180701@nixpkgs.nixlore.dev>
References: <180701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180701#issuecomment-1178965410
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While there is usually no reason to use ordering on submodule definitions, there is no reason it should fail either.

The alternative is to silently ignore the `mkBefore` context, which isn't propagated into the submodule's options. I don't think `submodule` should implement the ordering contract in any way shape or form, because it will eventually lead to submodule options having `mkBefore (mkAfter x))` which is meaningless without resorting to lexicographic ordering, assuming lexicographic ordering even has the intended effect.

> allow definition values to come with arbitrary metadata.

Often less is more. By allowing ignored metadata to seep into the module system implementation, we create a situation where it isn't clear which information is used, required or discarded, and where consumers of such information can pop up in unexpected places without having to consider the overall design of the module system, including bad interactions such as the one I just mentioned. We're finding out about it because it triggers an error, which is a better than allowing all sorts of ambiguities to build up over time.

That said, I am interested in carrying `_module` and `options` metadata through `submodule` and `attrsOf` for the purpose of allowing the module author to wire up standardized warnings and assertions, something like https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-1064987602, to revive that idea in a way that doesn't add strictness.
