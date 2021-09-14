From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Tue, 14 Sep 2021 17:28:42 +0000
Message-ID: <136429.c919363240@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-919363240
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR unfortunately broke my current setup too. I don't use the Nixpkgs Vim wrappers for plugin management and mostly use plain vim-plug to manage plugins outside of Nix. However, for a few plugins that rely on native binaries, I install them through Nix into the user profile and [refer to them by path](https://github.com/midchildan/dotfiles/blob/87608732484d47c755b475576e5c79abdaa89012/home/.vim/vimrc#L17). This approach now seems infeasible because plugins now collide with each other when installed into a single profile.

```
error: builder for '/nix/store/39z81igy5pclbwaixzbwrzdrkdxjk1bx-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > collision between `/nix/store/ls4jzi8smll06kpbj0fajk970mvwqs1q-vimplugin-coc-cmake-0.1.1/README.md' and `/nix/store/k0apqcjvvadslga711dgdr1q3djxbkhj-vimplugin-coc-clangd-0.14.1/README.md'
       For full logs, run 'nix log /nix/store/39z81igy5pclbwaixzbwrzdrkdxjk1bx-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/1jsdi1grrv69d74gf8wga9injakr4f1i-home-manager-generation.drv' failed to build
```
