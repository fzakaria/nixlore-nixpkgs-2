From: "kidonng" <kidonng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: remove `promptInit` in favor of `interactiveShellInit`
Date: Thu, 13 Jan 2022 23:59:38 +0000
Message-ID: <133161.c1012625880@nixpkgs.nixlore.dev>
In-Reply-To: <133161@nixpkgs.nixlore.dev>
References: <133161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133161#issuecomment-1012625880
X-GitHub-Login: kidonng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you can see `promptInit` and `interactiveShellInit` are present for the 3 popular shells `bash` `zsh` and `fish` and it makes sense to keep those options in sync. Now if `promptInit` should be removed from `fish` can the same be done for `bash` and `zsh`?

This is already noted in the PR description. If we want to keep them consistent we probably want to make a custom prompt in fish's `promptInit`.

> I think that the options should be consistent to not make shell tranzitioning a pain-in-the-ass

fish is not POSIX so the transition won't be trivial however. You can't expect to rename config key from bash/zsh to fish and everything just works.
