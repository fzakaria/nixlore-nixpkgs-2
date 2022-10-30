From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Sun, 30 Oct 2022 18:40:55 +0000
Message-ID: <198606.r1161172706@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#pullrequestreview-1161172706
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> the update script is relatively slow and therefore not included in the vim plugins update script

If it's just because the fetching is sequential, we could make it concurrent via `threading.Thread`. Since `nvim-treesitter` defines parser queries in their repo and must be sync with parser. I'd expect they are updated together.
