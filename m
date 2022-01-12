From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter.withPlugins: fix for macOS
Date: Wed, 12 Jan 2022 19:28:23 +0000
Message-ID: <154786.c1011380615@nixpkgs.nixlore.dev>
In-Reply-To: <154786@nixpkgs.nixlore.dev>
References: <154786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154786#issuecomment-1011380615
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, I think we should just solve this for all platforms:
> 
> ```
> postPatch = lib.optionalString (!stdenv.isLinux) ''
>   sed - i -e 's/".so"/".${hostPlatform.extensions.sharedLibrary}"/g' lua/nvim-treesitter/*.lua
> '';
> ```

I was not aware of `hostPlatform.extensions.sharedLibrary`, so your change seems much better (future proof) over my proposed solution if `s/sed - i/sed -i/`. Please feel free to commit your diff, and close this PR.

Thanks!
