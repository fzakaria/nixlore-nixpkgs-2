From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python interpreter ignores `.pth` in certain circumstances on current unstable
Date: Mon, 07 Aug 2023 07:29:34 +0000
Message-ID: <247555.c1667336115@nixpkgs.nixlore.dev>
In-Reply-To: <247555@nixpkgs.nixlore.dev>
References: <247555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247555#issuecomment-1667336115
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable, thanks for your attention and swiftness to respond!

It's definitely surprising non-standard behavior and effectively breaks console scripts and importing in nix shell. Farid and I sure did expect to just run the app script and `python -c 'import pthignr'` without import errors. I still don't understand how the `.pth` file can be in `sys.path` of the script and the import fail despite that. I thought the python interpreter would just "recurse into" everything in it's `sys.path` and that `.pth` files were either as good as static links as far as the interpreter is concerned or would be executed, if they contained code - nothing else involved.

Also generally use of `PYTHONPATH` is a smell to me, because if you just add something to it, that bypasses all the other side-effects of proper installation, like package metadata and entrypoints. I know nix takes care of that, at least, but it seems brittle and manual and people don't expect to have to set that when writing or using a `shell.nix`.
