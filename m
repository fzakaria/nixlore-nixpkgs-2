From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Sun, 04 Jun 2023 08:07:57 +0000
Message-ID: <221608.c1575458189@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#issuecomment-1575458189
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost forgot about my PR
 - https://github.com/NixOS/nixpkgs/pull/202517

`flattenAttrs` seems similar to `joinAttrsRecursive`.

I've updated it to document the strictness issues, at least for derivations, where that's not insignificant. In general I wouldn't recommend creating trees if you need to flatten them anyway.
You can turn a flat attrset with separator characters in the names into a tree without evaluating any of the leaves (which are just attribute values), but if you want to do the opposite, you're going to have to evaluate the leaves because they're mixed in with your non-leaf nodes.
