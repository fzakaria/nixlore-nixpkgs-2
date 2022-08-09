From: "JHonaker" <JHonaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Tue, 09 Aug 2022 13:49:54 +0000
Message-ID: <177375.c1209409069@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1209409069
X-GitHub-Login: JHonaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime, I've figured out an alternative way to install plugins in which `wrapRc` _is not_ tampered as a side-effect:
> ...
> There is no need to override the configuration file at all.

Thanks for this. I've been using a slightly tweaked version of this as a local flake pull together Neovim, the nightly overlay, and the dependency heavy plugins (treesitter and LSPs). Packer manages everything else. It works excellently.

After doing some debugging on the root issue: I noticed there is a clause in a comment that says we can't use `NVIM_SYSTEM_RPLUGIN_MANIFEST` if `configure != {}`. I'm not quite sure I follow the logic of that statement.

Why can't we just have Nix managed plugins be installed into the site library which are a pulled in just fine (evidenced by Hugo's flake example)?

Anyway, this line: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/editors/neovim/wrapper.nix#L48 is the culprit. It sets the wrapper to load from the store path of the written wrapRC. One _very hacky_ way to solve this would be to just source the `init.vim` or `init.lua` at the end of that vimrc.
