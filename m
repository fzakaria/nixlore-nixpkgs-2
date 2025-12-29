From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: fix checkout_ref() for "dumb http" repositories
Date: Mon, 29 Dec 2025 01:04:30 +0000
Message-ID: <116289.c3695206494@nixpkgs.nixlore.dev>
In-Reply-To: <116289@nixpkgs.nixlore.dev>
References: <116289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116289#issuecomment-3695206494
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @logan12358 , could you help check if PR #283663 addressed the issue?

I refactored the code a bit in PR #465497 to
- use if-else instead of and-or
- avoids fetching all tags whenever backward compatible (when not leaving `.git`)
- only clone again with the deep-clone-and-fetch-all-tags flags when the forst clone is not like that.

Nevertheless, it would be better if we could check if a remote support the smart protocol or not instead of retrying blindly, but I don't know how to implement such check.
