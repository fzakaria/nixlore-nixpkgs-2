From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: revert bad update
Date: Wed, 17 Nov 2021 08:12:00 +0000
Message-ID: <146342.c971335015@nixpkgs.nixlore.dev>
In-Reply-To: <146342@nixpkgs.nixlore.dev>
References: <146342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971335015
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that there is a hash mismatch—

```
$ git checkout 1a270c8
$ nix build .\#vimPlugins.vim-colorschemes
error: hash mismatch in fixed-output derivation '/nix/store/59s75xa7338nwfrrn30nz6cp1qwjn995-source.drv':
         specified: sha256-5Y29LUC1cddrX/mwLQoMTWxRcvXHYrgRo+s5IKRx+k4=
            got:    sha256-JhBnyvuKqP0ddKTUi+oVrfBd4Af/pxW4Goe+DfjB6LE=
error: 1 dependencies of derivation '/nix/store/847xbd3pcnch8hnr8rjwnhmlan978k6d-vimplugin-vim-colorschemes-2020-05-15.drv' failed to build
```

(Running `nix-hash to-base32 --type sha256 [hash]` shows these are the same hashes as mentioned in the original linked comment https://github.com/NixOS/nixpkgs/pull/145640#issuecomment-971126083.

---

> > Weird, why revert it instead of fixing the hash?
> 
> Cause this makes me distrust the auto-generated update commit. Maybe it was altered by hand?

Perhaps it'll be better to run `update.py` again?
