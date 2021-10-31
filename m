From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Sun, 31 Oct 2021 18:09:19 +0000
Message-ID: <140792.c955767246@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-955767246
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While #144014 breaks the infinite recursion when `useNixStoreImage` is disabled, the same could occur in a test that does use it. We can use two basic techniques:
 - shadow known bad config values using `//` and whatnot. This allows the expression to fail before it would enter into infinite recursion.
 - don't pass the real `nodes` into `testScript`, but a very similar set of nodes with `additionalPaths` mkForced to `[]`.

The first has no performance impact. The second does.
If we combine them, we only have a performance impact when necessary, but we lose a bit of safety when it comes to new options in the future.
