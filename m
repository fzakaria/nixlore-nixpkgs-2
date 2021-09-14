From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Vim remove share/runtime/NAME prefix from the installed folder
Date: Tue, 14 Sep 2021 08:44:21 +0000
Message-ID: <136429.c918943326@nixpkgs.nixlore.dev>
In-Reply-To: <136429@nixpkgs.nixlore.dev>
References: <136429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136429#issuecomment-918943326
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke my neovim setup with:
```
Error detected while processing /nix/store/v9kzjnggildi4871b7133vn80n268qk9-init.vim:
line   49:
E185: Cannot find color scheme 'base16-tomorrow-night'
line  341:
E5108: Error executing lua [string ":lua"]:3: module 'lsp_extensions' not found:
        no field package.preload['lsp_extensions']
        no file '/nix/store/qk5s59q876lln54n5dbicr77zzh0hhqd-luajit-2.1.0-2021-08-12-env/share/lua/5.1/lsp_extensions.lua'
        no file '/nix/store/qk5s59q876lln54n5dbicr77zzh0hhqd-luajit-2.1.0-2021-08-12-env/share/lua/5.1/lsp_extensions/init.lua'
        no file '/nix/store/qk5s59q876lln54n5dbicr77zzh0hhqd-luajit-2.1.0-2021-08-12-env/lib/lua/5.1/lsp_extensions.so'
```

Config: https://github.com/rvolosatovs/infrastructure/blob/7f301f9375a1df69ec41cbe7c1ad0c11feff9fbc/nixpkgs/neovim/config.nix#L5-L354
Plugins are setup via `vim-plug` though, which, I believe is the cause: https://github.com/rvolosatovs/infrastructure/blob/7f301f9375a1df69ec41cbe7c1ad0c11feff9fbc/nixpkgs/neovim/default.nix#L8-L47

I'm quite sure we should not be silently breaking setups of everyone depending on supported features.
I propose to either remove the other plugin systems with appropriate documentation on how to migrate (although are we sure that the existing functionality covers all the use cases?) or revert this PR
