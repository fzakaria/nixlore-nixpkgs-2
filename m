From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter.withPlugins: fix for macOS
Date: Wed, 12 Jan 2022 18:37:43 +0000
Message-ID: <154786.r850861118@nixpkgs.nixlore.dev>
In-Reply-To: <154786@nixpkgs.nixlore.dev>
References: <154786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154786#pullrequestreview-850861118
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, I think we should just solve this for all platforms:
```
postPatch = lib.optionalString (!stdenv.isLinux) ''
  sed - i -e 's/".so"/".${hostPlatform.extensions.sharedLibrary}"/g' lua/nvim-treesitter/*.lua
'';
```
