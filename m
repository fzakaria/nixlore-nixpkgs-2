From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: codelldb inside of vscode-lldb extension doesn't work
Date: Wed, 23 Feb 2022 00:48:19 +0000
Message-ID: <160874.c1048351779@nixpkgs.nixlore.dev>
In-Reply-To: <160874@nixpkgs.nixlore.dev>
References: <160874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160874#issuecomment-1048351779
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some work that fixes this:

1. `codelldb` just uses regular lldb now, we can drop the "fork" with the "rust-enabled" check
2. `codelldb` tries to exec-itself in certain scenarios and must be patched so that it properly calls its wrapped version

But most of all, it seems like `lldb-vscode` is ... just built as part of `lldb` already. I'm not even sure if there's a huge point in bothering with `codelldb` and `vscode-lldb` in general.

I really wish this were less messy. `codelldb` was a hassle to figure out, `lldb-vscode` has a bad name, the repo that you find online is old and says darwin-only. yeesh.
