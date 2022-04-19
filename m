From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Tue, 19 Apr 2022 14:35:20 +0000
Message-ID: <168954.c1102733364@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1102733364
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also broke `emacsclient` since the wrapper is also used for it and it adds `-l cl-loaddefs -l nix-generated-autoload` and `-l` is not supported by `emacsclient`.

```
❯ emacsclient README.md
/nix/store/wj5smb3gajv52wc2g6kqigcyhxf7hrfc-emacs-pgtkgcc-20220417.0/bin/emacsclient: unrecognized option '-l'
Try '/nix/store/wj5smb3gajv52wc2g6kqigcyhxf7hrfc-emacs-pgtkgcc-20220417.0/bin/emacsclient --help' for more information
```
