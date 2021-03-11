From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fzfWrapper: place the fzf binary in the plugin's bin dir
Date: Thu, 11 Mar 2021 00:54:57 +0000
Message-ID: <115818.c796335476@nixpkgs.nixlore.dev>
In-Reply-To: <115818@nixpkgs.nixlore.dev>
References: <115818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115818#issuecomment-796335476
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what if you pass fzf as a runtime buildInput ?

It looks for fzf in ../bin/fzf first as you can see [here](https://github.com/junegunn/fzf/blob/f4e1ed25f224d0ebb4e6bd27c4a012a42c1ccfcd/plugin/fzf.vim#L172).

If we add it to the runtime buildInputs it will be in the PATH and might end up picking up another fzf depending on the user's PATH  which will break its purity.
