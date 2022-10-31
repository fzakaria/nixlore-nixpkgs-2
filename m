From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter: add tree sitter grammars
Date: Mon, 31 Oct 2022 08:34:00 +0000
Message-ID: <198606.r1161452020@nixpkgs.nixlore.dev>
In-Reply-To: <198606@nixpkgs.nixlore.dev>
References: <198606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198606#pullrequestreview-1161452020
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I tried wrapping everything in current.futures.ThreadPoolExecutor.map and then concating the strings in the end, but I didn't see any performance gain, probably because the internal nix calls made by nix-prefetch are still single threaded due to locking

I filed the bug to `nix-prefetch`. https://github.com/msteen/nix-prefetch/issues/46

Well, we could still move the fetching&generating logic into a function, and leave a simple top-level for-statement. So that we can migrate to a threaded version easily when the bug is fixed.
