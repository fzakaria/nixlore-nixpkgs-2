From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 12:01:16 +0000
Message-ID: <177375.c1153827950@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153827950
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the case of nix, it's expected, you want a deterministic neovim install and so it should ignore what's in your home

I want the built package to be deterministic (e.g.: build the same program and plugins deterministically), but I want it to read my local configuration normally. That is, I want **the build** to be deterministic, not runtime itself.

I understand that some people may want to load a configuration file specified nix expressions. It such a configuration is specified, I can see how it makes sense to ignore the user-local configuration. But if such a thing is not explicitly specified, then it doesn't make sense to override the default configuration.

>  It's possible to escape this by sourcing the user init.vim from the generated /nix/store/...-init.vim.

That's a rather ugly hack TBH. I'd have write nix code to tell vim to read a vimscript file which merely tells it read the default configuration file. It's a lot of code to do, essentially, `noop`, since it ends up doing what nvim would do out of the box.

> You can disable the behavior by overriding the wrapRc.

I'll be honest and admit I haven't figured out how to do this in the `flake.nix` I'm writing. But I do believe that `wrapRc` should not suddenly switch from `false` to `true` just because there are plugins installed. This is a rather unrelated side-effect.

If `wrapRc` changes depending on inputs, it should be when a non-empty `rc` is available.
