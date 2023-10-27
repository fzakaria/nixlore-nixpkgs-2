From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Fri, 27 Oct 2023 08:59:34 +0000
Message-ID: <222907.c1782554988@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1782554988
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto the failing test uses `makeNeovimConfig` from `neovimUtils` and that in turn uses `vimUtils`. What do you think is the best course of action?
- add a `customLuaRc` argument to `makeNeovimConfig`
- rewrite the tests to use the new wrapper
- rewrite the assertion in the tests to handle the vim file sourced from the lua init file
