From: "simonwjackson" <simonwjackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsserver starts with `Cannot find package 'typescript'`
Date: Fri, 13 Jan 2023 17:46:36 +0000
Message-ID: <210051.c1382186601@nixpkgs.nixlore.dev>
In-Reply-To: <210051@nixpkgs.nixlore.dev>
References: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051#issuecomment-1382186601
X-GitHub-Login: simonwjackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the previous solutions worked for me. Here is a quick fix to get back up and running until the package is fixed:

##### Terminal:
```bash
$ npm i --global typescript-language-server typescript
```
##### Neovim Config (lua):
```lua
require('lspconfig')['tsserver'].setup {
  -- your configs here
  cmd = {
    os.getenv("HOME") .. "/.npm-packages/bin/typescript-language-server",
    "--stdio",
    "--tsserver-path",
    os.getenv("HOME") .. "/.npm-packages/lib/node_modules/typescript-language-server/lib"
  }
}
```
