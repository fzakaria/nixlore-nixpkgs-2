From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Move dynamic libraries for grammar parsers into lib/
Date: Sun, 07 May 2023 21:11:32 +0000
Message-ID: <230547.c1537541607@nixpkgs.nixlore.dev>
In-Reply-To: <230547@nixpkgs.nixlore.dev>
References: <230547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230547#issuecomment-1537541607
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do, actually.

For a while, I was using the `admin/notes/tree-sitter/build-module/build.sh` script from the emacs source tree to build them myself from the raw upstream source in the various tree-sitter-XXX repos.  For that, I was using code like this: https://gist.github.com/clhodapp/4d9431c409d1bee2ab84e67519ed5896#file-from-raw-source-nix

That was honestly pretty annoying because it created a LOT of rebuilding for me but it worked so I kept it for a while. However, upstream emacs eventually dropped that script from the emacs 29 development branch and when that happened, I switched to just symlinking the generated files from the existing tree-sitter grammars in nixpkgs. For that, stole from the existing code in `/pkgs/development/tools/parsing/tree-sitter/default.nix` from nixpkgs to create:
https://gist.github.com/clhodapp/4d9431c409d1bee2ab84e67519ed5896#file-from-nixpkgs-tree-sitter-nix
