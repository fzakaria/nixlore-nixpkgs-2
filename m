From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.trivialBuild: generate autoload file
Date: Fri, 12 May 2023 12:37:18 +0000
Message-ID: <231411.c1545678485@nixpkgs.nixlore.dev>
In-Reply-To: <231411@nixpkgs.nixlore.dev>
References: <231411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231411#issuecomment-1545678485
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR alone is very safe and does not break anything.  In the worst case, it generates an autoload file with a wrong name.

With this patch applied, if we **also** delete the [line][1] to generate the autoload file in the header-file-mode package, the autoload functionality of that package breaks because this PR generates header-file-mode-autoloads.el but the right name for the autoload file should be header-file-autoloads.el.  A fix for this is to change the pname of that package from header-file-mode to header-file, which follows the convention of other Emacs packages.

[1]: https://github.com/NixOS/nixpkgs/blob/897876e4c484f1e8f92009fd11b7d988a121a4e7/pkgs/applications/editors/emacs/elisp-packages/manual-packages/header-file-mode/default.nix#L22
