From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnquery: init at 9.11.0
Date: Sun, 27 Aug 2023 05:24:23 +0000
Message-ID: <251554.c1694574613@nixpkgs.nixlore.dev>
In-Reply-To: <251554@nixpkgs.nixlore.dev>
References: <251554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251554#issuecomment-1694574613
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that's a quite common problem. If nix finds a derivation with the specified hash in your nix store, it just assumes it to be the correct one, without notifying you. The most basic solution is to remove the hash, rebuild, and readd the hash from the error message.

I think a nice way to do this is to use [`nix-update`](https://github.com/Mic92/nix-update), which bumps both the version number and hash for you. While some packages require more advanced update scripts, adding `passthru.updateScript = nix-update-script { };` is usually fine for most cases. Then you could do `nix-update cnquery` to update it.
