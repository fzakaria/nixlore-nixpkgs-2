From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-lldb: Switch to LLDB from LLVM 13
Date: Thu, 28 Oct 2021 23:57:25 +0000
Message-ID: <143256.c954306409@nixpkgs.nixlore.dev>
In-Reply-To: <143256@nixpkgs.nixlore.dev>
References: <143256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143256#issuecomment-954306409
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Instead I just tried using the LLDB from nixpkgs directly and it seems to be working.
>
> No.
>
> The mainstream LLVM doesn't work at all with rust-specific types, like the fundamental `enum`, since they now drop and reject language plugins. You can try to lookup an `Option<i32>`, `Vec<Option<_>>` or any other user defined `enum`. They would always show as `{...}`, rather than the variant name and carried data for rust-forked LLVM. Since `enum` is such a basic and widely used structure, this breakage is intolerable.

OK, I was able to confirm this. I set a breakpoint after some `Option` and it indeed only shows as `{...}`
>
> > See [vadimcn/vscode-lldb#527](https://github.com/vadimcn/vscode-lldb/issues/527) for an example.
>
> I'm on nixpkgs master (vscode-lldb 1.6.8 with custom lldb) and cannot reproduce the issue. I tried a random crate and breakpoints inside dependency crates can hit without issue. Breakpoints in other crates of workspace also works. If you mean to set breakpoint inside std, please ensure you have `sourceMap` set to your rust src directory in your vscode settings.

I meant a simple breakpoint within my own crate.

I retried without this commit (so just vscode-lldb 1.6.8 but with LLVM 12 sources) and it seems to work now again. I have no idea what changed. Maybe I didn't restart vscode properly or something.

I'm happy as long as it works, I'll close the MR.

> Of course, it would be great if you could migrate or encourage the author of vscode-lldb to migrate these tons of patches from LLVM 12 to LLVM 13. https://github.com/vadimcn/llvm-project/commits/codelldb/12.0.0

Do we not just have to point to https://github.com/rust-lang/llvm-project/tree/rustc/13.0-2021-09-30 instead? Or does the vscode-lldb fork of the fork have bunch of patches on top? I didn't see that repo updated for a long time so I must assume they are either silently building from `rust-lang` repo or they are using vanilla LLVM.
