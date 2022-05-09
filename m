From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update
Date: Mon, 09 May 2022 09:10:10 +0000
Message-ID: <172096.c1120846045@nixpkgs.nixlore.dev>
In-Reply-To: <172096@nixpkgs.nixlore.dev>
References: <172096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172096#issuecomment-1120846045
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi thanks for the PR ! 

> git blame says the update script is written by you: is this behaviour intended?

sadly not. It's an issue that needs to be fixed since it makes updating the package set tricky. It is supposed to use "mirror://" url https://github.com/nix-community/luarocks-nix/blob/6aa1d59e88eaef72d699477c3e7aa98b274ca405/src/luarocks/cmd/nix.lua#L86 but for some reason, I broke it at some point.

Since we are close to the branchoff for nixos 22.05, it might not be the best idea to update everything, if you are just interested in dkjson, you can just update that one. if there is a patch to fix lua-lsp, we can add it to fix the issues.


> The readline package has some trouble finding and extracting the source zip file.

damn 

> The luv package has some trouble removing a test file.

Arf I bumped luv recently for the neovim release and added this test removal. Just ignore the bump for luv or if you want to fix it, it should probably be a matter of finding the new filename or remove the `rm test/filename`
