From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 22 Sep 2023 23:27:51 +0000
Message-ID: <244696.c1732124127@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1732124127
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thought (maybe there's a better place to have this discussion?):

Would it make sense to add a tree-sitter bundle that puts all of `parser/*.so` files in a single directory so that vim can just pass that single path to tree-sitter that will lazy-load based on the name rather than evaluating 220+ separate paths at start time? ~~(Seems to take around 500ms for my machine, and that's with an NVMe.)~~ [Edit: Actually not convinced that's the only source of my lag]
