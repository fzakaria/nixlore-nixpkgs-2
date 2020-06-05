From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Fri, 05 Jun 2020 14:22:31 +0000
Message-ID: <89380.c639527640@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-639527640
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have now deduped the 900 GB `/nix/store` of my `static-haskell-nix-ci` build server.

Not exactly. You made a space-efficient backup. To really dedupe, you have to delete the 900GB of data in `/nix/store/` and mount your copy via `sudo bup fuse -o /nix/store`. This might actually work as long as you do not write to the store (or put another filesystem overlay to catch the writes).
