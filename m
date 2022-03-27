From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Sun, 27 Mar 2022 20:14:13 +0000
Message-ID: <164994.c1080010427@nixpkgs.nixlore.dev>
In-Reply-To: <164994@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#issuecomment-1080010427
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old wrapper had `vimExecutableName` and `gvimExecutableName` arguments (and that's all it needed since it only wrapped vim and gvim). Since I don't want to just drop that bit of configurability, and I also don't want to add one argument per potentially wrapped executable, I made a single argument that takes advantage of shell expansion, so that e.g. if you want vim-with-plugins and gvim-with-plugins you pass `executableName = "$exe-with-plugins"` (or you just set `name = "vim-with-plugins"` and then `executableName` defaults to that).

Not sure how I can make the release notes clearer (they're already pretty long and the documentation/source is there for the details).
