From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsserver starts with `Cannot find package 'typescript'`
Date: Tue, 10 Jan 2023 23:42:28 +0000
Message-ID: <210051.c1378040732@nixpkgs.nixlore.dev>
In-Reply-To: <210051@nixpkgs.nixlore.dev>
References: <210051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210051#issuecomment-1378040732
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting --tsserver-path did fix the issue
```
lspconfig.tsserver.setup({
	autostart = true,
    -- TODO should be generated/fixed in nix
    cmd = {
      "typescript-language-server",
          "--stdio",
          "--tsserver-path",
          -- found with 'nix build .#nodePackages.typescript'
          "/nix/store/34pzigggq36pk9sz9a95bz53qlqx1mpx-typescript-4.9.4/lib/node_modules/typescript/lib"
    }
})
```
