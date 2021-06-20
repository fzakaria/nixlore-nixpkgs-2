From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.matklad.rust-analyzer broken
Date: Sun, 20 Jun 2021 16:53:54 +0000
Message-ID: <127577.c864582398@nixpkgs.nixlore.dev>
In-Reply-To: <127577@nixpkgs.nixlore.dev>
References: <127577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127577#issuecomment-864582398
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 1dc8d8f0c443df7c477dd44c3c914085d8c40347, a node-package update, which updates vsce. Upstream also tried to upgrade vsce but [reverted due to "break things"](https://github.com/rust-analyzer/rust-analyzer/commit/16e142cd395f264ba5c6c3814ece92431415c089#diff-5327de443060217a48dced224bfca8b87dc60e5f9b3f8550c4782776295121f0L3257-R3270)
I assume the issue is from vsce and need to lock down its version.
I'll wait for the 2021-06-21 release and check it again.
