From: "quark-zju" <quark-zju@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Wed, 23 Nov 2022 01:26:21 +0000
Message-ID: <201798.c1324434677@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1324434677
X-GitHub-Login: quark-zju
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbar1 The dependencies are the same for all platforms. The zip used on Windows is an optimization since reading too many small files are slower on Windows' filesystem. On other platforms, we use `site-packages/` or just provide the dependencies as plain files for the dependencies. That said, they are mainly just `IPython` dependencies for the `debugshell` command, and `toml` for EdenFS on Windows support. So if they are missing most commands might still run. The documentation site has a few references to the `debugshell` command though, since it could be useful for developers to explore internals.
