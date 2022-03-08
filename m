From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Tue, 08 Mar 2022 07:13:22 +0000
Message-ID: <150239.c1061476947@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-1061476947
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm using this daily from my own fork. It is just a bit tricky to maintain, so I don't know would it make sense to merge it like this to master.

Can you elaborate on why it's difficult to maintain? I just started using your changes, and bumped the version to `0.11.3` for both `tsc` and `tree-sitter-grammars` and it just works :tm: (Nice work btw :+1:)

> 
> Would be awesome if somebody could make this to compile all the needed code and skip the downloading logic of the library. Especially version updates are annoyingly tricky to get right.

You mean compiling each of these submodules: https://github.com/emacs-tree-sitter/tree-sitter-langs/tree/master/repos ? I don't think that is a good idea because you'd need a `cargoSha256` for each module, right? That would make it harder to update, although maybe this can be automated with a script of sorts?
