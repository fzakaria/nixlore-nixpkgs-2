From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-parsers: init
Date: Wed, 17 May 2023 12:55:08 +0000
Message-ID: <232253.r1430619451@nixpkgs.nixlore.dev>
In-Reply-To: <232253@nixpkgs.nixlore.dev>
References: <232253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232253#pullrequestreview-1430619451
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, this is the solution I had in mind.
Of course it's a tiny bit ugly to introduce `nvim-treesitter-parsers` as a separate pseudo-plugin package here (since you're not supposed to use them directly), but OTOH I'm not aware of a way to get Hydra to build specific packages without exposing them  somehow.

One idea that just came to my mind: Would it make sense to use a `lib.warn` on `nvim-treesitter-parsers`, so that users referencing it are told they should use `nvim-treesitter.withPlugins` instead?

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
