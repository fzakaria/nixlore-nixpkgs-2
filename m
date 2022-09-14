From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: 1.6.10 -> 1.7.4
Date: Wed, 14 Sep 2022 00:25:08 +0000
Message-ID: <191133.c1246083417@nixpkgs.nixlore.dev>
In-Reply-To: <191133@nixpkgs.nixlore.dev>
References: <191133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191133#issuecomment-1246083417
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the resulting lldb and it was able to pretty print Rust `Vec` types. However, it didn't seem to print `Option` types at all... Looking at the [manual](https://github.com/vadimcn/vscode-lldb/blob/master/MANUAL.md#rust-language-support), it never says that this is supported...

Does anyone know what the current state of @vadimcn's LLVM fork is? Maybe this is just not supported anymore, and we should be using upstream LLDB 14 instead. @oxalica, perhaps you know?

Also, strangely, running `lldb --version` yields output solely:

```
lldb version 14.0.6
```

so I wasn't able to verify that indeed this derivation builds the codelldb llvm fork, as per:
https://github.com/NickHu/nixpkgs/blob/d8191473dceebb57541ab3b4f5123dbcb40ef1fd/pkgs/applications/editors/vscode/extensions/vscode-lldb/lldb.nix#L27-L31
so it's possible that I didn't override it correctly.
