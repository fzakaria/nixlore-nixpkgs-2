From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: add wrapRc option
Date: Fri, 02 Jul 2021 13:56:15 +0000
Message-ID: <128827.c873018185@nixpkgs.nixlore.dev>
In-Reply-To: <128827@nixpkgs.nixlore.dev>
References: <128827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128827#issuecomment-873018185
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backward compatibility: previously, the `neovim` installed from nixpkgs would look in `~/.config/nvim/` for config files. In a recent change, `wrapRc = true` essentially became the default, so `neovim` would no longer look for config files. To get the old behaviour, I install the package `neovim.override { wrapRc = false; }`.

Other options: I'm referring to the difference between the parameters of `wrapper` and the parameters of `legacyWrapper`. As well as `wrapRc`, there are `wrapperArgs`, `manifestRc`, `rubyEnv`, and `neovimRcContent` that I don't see an equivalent of in `legacyWrapper`. I don't understand most of these options, which is part of the reason why I didn't want to include them initially.
