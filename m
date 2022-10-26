From: "kulabun" <kulabun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Wed, 26 Oct 2022 03:25:58 +0000
Message-ID: <197682.c1291446719@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1291446719
X-GitHub-Login: kulabun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that some packages are platform specific and some are not. Nix [adds arch suffix in the end](https://github.com/NixOS/nixpkgs/blob/dc111d84f0745c720cc27a0295d46fb03e69ba75/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix#L6), but [update_installed_exts.sh](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh) don't.

**This one don't have platform specific versions:**
https://marketplace.visualstudio.com/items?itemName=asvetliakov.vscode-neovim#version-history

**This one have platform specific versions:**
https://marketplace.visualstudio.com/items?itemName=hashicorp.terraform#version-history
