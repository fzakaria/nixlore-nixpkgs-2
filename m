From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Fri, 17 Jun 2022 19:54:12 +0000
Message-ID: <177375.c1159186480@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1159186480
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, there's no need to for these snippets to be dropped into config.vim; they could be dropped into sysinit.vim. See :h sysinit.vim. It's intended for including configuration that's defined by the system administrator, so it would make sense for nix-defined configuration to be dropped in there. The end result would be that neovim never ignores the user's configuration file, but you can also add snippets of configuration via nix too.

well the fact that my neovim configuration does not break apart when run on another distro where the default sysinit.vim would break it if it was read is a feature. Being hermetic is a goal for many people and it does have use cases. So never ignoring the user's configuration file is a no-no imo. I agree with your surprise that adding plugins removes the configuration, but specifying a configuration and only having what was specified is very common in the nix land and definitely a goal.

> I'm not a fan of this approach of "adding snippets of configuration as strings in the nix definition". Why is this better than a regular lua (or vimscript) file?

I works better with overrideAttrs and friends. In some sense it is better composable.
You can do `confAsString = builtins.readFile ./the_file_that_works_on_other_distros.lua`. With the contrary, you could do `confAsFile = builtins.toFile "the string";` but you cannot use `+` to append to it with overrideAttrs and so on.
