From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Thu, 24 Nov 2022 00:40:42 +0000
Message-ID: <201798.c1325807173@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1325807173
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pbar1 The dependencies are the same for all platforms. The zip used on Windows is an optimization since reading too many small files are slower on Windows' filesystem. On other platforms, we use `site-packages/` or just provide the dependencies as plain files for the dependencies. That said, they are mainly just `IPython` dependencies for the `debugshell` command, and `toml` for EdenFS on Windows support. So if they are missing most commands might still run. The documentation site has a few references to the `debugshell` command though, since it could be useful for developers to explore internals.

@quark-zju Good to know - that means we can filter out the zips in the Nix builds if they're only needed on Windows. As for the pyassets mainly being used for IPython - do you think any of them will be used _not_ for IPython in the future? In any case, I'm in favor of keeping the functionality as is in this pr (we've got the generated python deps, `debugshell` should work).
