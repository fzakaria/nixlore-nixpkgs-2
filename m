From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: make the build reproducible
Date: Sun, 01 Jan 2023 15:03:48 +0000
Message-ID: <208103.rc1059763140@nixpkgs.nixlore.dev>
In-Reply-To: <208103.rc1059689655@nixpkgs.nixlore.dev>
References: <208103@nixpkgs.nixlore.dev> <208103.rc1059689655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208103#discussion_r1059763140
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

I don't see why you think the proposed change would be an improvement.

IMHO the original code fairly clearly showed the intent that, if a different lua was used for code generation than for the runtime, then we don't want to codegen lua to 'leak' into the references. The new notation might save a 'not' and some parentheses, but now to understand what's going on on this line you have to understand that `codegenLua` is different from `lua` if and only if `lua.pkgs.isLuaJIT` is true. That seems less readable/maintainable to me.
