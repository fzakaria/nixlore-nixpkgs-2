From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: add attrsRec type
Date: Mon, 11 Oct 2021 18:00:37 +0000
Message-ID: <141274.r776544713@nixpkgs.nixlore.dev>
In-Reply-To: <141274@nixpkgs.nixlore.dev>
References: <141274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141274#pullrequestreview-776544713
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this is a good idea. Both `types.attrs` and the one introduced in this PR are both untyped in their values (they accept anything, without checking), and their final result depends on merging order (which is very unintuitive).

Instead you should use `types.attrsOf <subtype>` which doesn't have these problems.
