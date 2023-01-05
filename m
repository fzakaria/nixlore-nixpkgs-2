From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Thu, 05 Jan 2023 12:47:37 +0000
Message-ID: <208103.rc1062437182@nixpkgs.nixlore.dev>
In-Reply-To: <208103.rc1059689655@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.rc1059689655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1062437182
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -89,7 +107,7 @@ in
>        substituteInPlace src/nvim/version.c --replace NVIM_VERSION_CFLAGS "";
>      '';
>      # check that the above patching actually works
> -    disallowedReferences = [ stdenv.cc ];
> +    disallowedReferences = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;

> The condition will be wrong if the passed in lua is overwritten to  `deterministicLuajit.withPackages (ps: with ps; [ mpack lpeg ])`.

if the passed in lua is overwritten to `deterministicLuajit.withPackages (ps: with ps; [ mpack lpeg ])` then it is expected that there is a runtime reference to that version of Lua, so in that case `disallowedReferences = [ stdenv.cc ] ++ lib.optional (lua != codegenLua) codegenLua;` is correct and `disallowedReferences = [ stdenv.cc ] ++ lib.optional lua.pkgs.isLuaJIT codegenLua;` is wrong.

> chaining condition on the results of other conditions is bad coding style and makes following the code more complicated. Both condition should be based on the same boolean expression.

I disagree, I'd argue in some cases (like here) repeating the same boolean logic in multiple places is bad coding style, and referring to well-named variables captures the intent of the code better and makes it easier to understand, not more complicated.
