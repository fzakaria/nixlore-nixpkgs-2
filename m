From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Fri, 24 Mar 2023 21:29:38 +0000
Message-ID: <222907.c1483425619@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1483425619
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oddlama do you know if `neovim.tests.run_nvim_with_ftplugin` is currently broken? For me it hangs on master and on my branch. All other tests seem to pass even without changes to pkgs/applications/editors/neovim/tests/default.nix.

If I change the line you showed from "init.vim" to "init.lua" the situation stays the same.

I assume that my change should not have any effect on existing code as I added a new key to the argument set. The only case where existing code could result in changed behaviour is, when the caller did not specify either neovimRcContent or neovimLuaRcContent, in which case an empty config file `init.lua` is generated instead of the empty `init.vim` from before.

The other change is that the given neovim(Lua)RcContent appears in the wrapped `neovim.passthrough.initRc`.
