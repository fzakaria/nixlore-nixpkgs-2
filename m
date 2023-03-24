From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add init.lua support to neovim
Date: Fri, 24 Mar 2023 12:04:31 +0000
Message-ID: <211998.c1482694510@nixpkgs.nixlore.dev>
In-Reply-To: <211998@nixpkgs.nixlore.dev>
References: <211998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211998#issuecomment-1482694510
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I would like to implement this, because I want to use it myself but I am a bit at loss how it all comes together in the neovim derivation and related code.

1. You mention `pkgs/applications/editors/neovim/wrapper.nix`. That file defines a wrapper function for neovim. This wrapper function has an argument `neovimRcContent` that should be a string of vimL which is written to the `init.vim` file that is used to the wrapper.
  Do you want to add an extra argument `neovimLuaRcContent` or do you want to change the semantics of the existing argument from vimL to lua?
2. You mention `extraConfig`. Under `pkgs/applications/editors` there is only one occurrence of this string, in  `pkgs/applications/editors/neovim/build-neovim-plugin.nix` where it is used as in a function argument to override a luarocks derivation. So I assume you meant something else. But what? Maybe `neovimRcContent` from point 1?
3.  I assume that `pkgs.neovim.passthrough.initRc` is set by the wrapper function in  `pkgs/applications/editors/neovim/wrapper.nix`, so changing that to lua should be easy once I know which arguments we want to have where.

Can you shed some light for me here?
