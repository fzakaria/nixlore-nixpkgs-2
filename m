From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: Switch to LLDB from LLVM 13
Date: Thu, 28 Oct 2021 06:42:03 +0000
Message-ID: <143256.c953547468@nixpkgs.nixlore.dev>
In-Reply-To: <143256@nixpkgs.nixlore.dev>
References: <143256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143256#issuecomment-953547468
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead I just tried using the LLDB from nixpkgs directly and it seems to be working.

No.

The mainstream LLVM doesn't work at all with rust-specific types, like the fundamental `enum`, since they now drop and reject language plugins. You can try to lookup an `Option<i32>`, `Vec<Option<_>>` or any other user defined `enum`. They would always show as `{...}`, rather than the variant name and carried data for rust-forked LLVM. Since `enum` is such a basic and widely used structure, this breakage is intolerable.

> See vadimcn/vscode-lldb#527 for an example.

I'm on nixpkgs master (vscode-lldb 1.6.8 with custom lldb) and cannot reproduce the issue. I tried a random crate and breakpoints inside dependency crates can hit without issue. Breakpoints in other crates of workspace also works.
If you mean to set breakpoint inside std, please ensure you have `sourceMap` set to your rust src directory in your vscode settings.

Of course, it would be great if you could migrate or encourage the author of vscode-lldb to migrate these tons of patches from LLVM 12 to LLVM 13.
https://github.com/vadimcn/llvm-project/commits/codelldb/12.0.0
