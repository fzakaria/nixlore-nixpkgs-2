From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Mon, 30 Oct 2023 08:56:09 +0000
Message-ID: <222907.c1784746554@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1784746554
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests also use the `plugin.*.config` key to inject viml code from a plugin into the generated init.vim file. Is it in scope for this PR to also add support for a  `plugin.*.luaConfig` key to the arguments of `makeNeovimConfig`?

The problem here is that `makeNeovimConfig` uses `vimUtils.vimrcContent` which is obviously not lua-config aware.  

This leads me to a more general observation: it seems that all the helper functions and wrappers around neovim use different argument names for similar or the same thing and this seems to be partly because they try to be similar to the vim helper functions.  Is it a good idea to try to structure this all a bit better or is it just not worth the work?
