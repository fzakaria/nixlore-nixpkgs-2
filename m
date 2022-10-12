From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: make usage of luaPackages less confusing
Date: Wed, 12 Oct 2022 22:11:53 +0000
Message-ID: <195732.c1276786519@nixpkgs.nixlore.dev>
In-Reply-To: <195732@nixpkgs.nixlore.dev>
References: <195732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195732#issuecomment-1276786519
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the PR, on current master for instance, the src from vim/generated.nix is ignored, e.g.:
```
nix-build -A vimPlugins.nvim-cmp
this path will be fetched (0.04 MiB download, 0.25 MiB unpacked):
  /nix/store/xmv7cbrhich6lq9q8189zfr195ppwakn-lua5.1-nvim-cmp-0.0.1-2
copying path '/nix/store/xmv7cbrhich6lq9q8189zfr195ppwakn-lua5.1-nvim-cmp-0.0.1-2' from 'https://cache.nixos.org'...
/nix/store/xmv7cbrhich6lq9q8189zfr195ppwakn-lua5.1-nvim-cmp-0.0.1-2
```
with this PR, the source overrides the lua package src and also updates its version/name (I introduced a rockspecVersion field to keep track of the original rockspec name and still be able to find it in the src).
```
nix-build -A vimPlugins.nvim-cmp
/nix/store/dqr1w40i614j1zj0jjkisd2n15mzpkcv-lua5.1-nvim-cmp-2022-10-11
```
^ notice how the name changes. I was able to rebuild on master. Was not able to test on staging.
