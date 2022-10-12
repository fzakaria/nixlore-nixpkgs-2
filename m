From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Wed, 12 Oct 2022 16:48:22 +0000
Message-ID: <192218.c1276465819@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1276465819
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So dropping the patch did not work... It ends up failing when trying to call `flisp` at some point (I think) earlier in the build process.

Regarding an equivalent of `RPATH`: it seems that Darwin has something called an `install_name` that [needs to be set](https://stackoverflow.com/a/4514831) and it looks like [other packages](https://github.com/NixOS/nixpkgs/blob/349de7a4a9bc356e91302dbbeefd4a6dcc78abc7/pkgs/misc/ghostscript/default.nix#L101-L105) use `install_name_tool` to set this but I think Julia's build process might be a bit _too_ special for this to work... at least my attempts have thus far failed (I've only tried adding a snippet, like the one I linked to above, in the `postFixup` or `postInstall` phases but I think the problem occurs as part of the build phase).

Maybe there's someone more knowledgable in the Darwin build process that we can pester?
