From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: add a patch to fix emacs easypg
Date: Mon, 31 Jul 2023 14:52:02 +0000
Message-ID: <245479.c1658531578@nixpkgs.nixlore.dev>
In-Reply-To: <245479@nixpkgs.nixlore.dev>
References: <245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245479#issuecomment-1658531578
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we try something like :
```nix
  ++ lib.optionals (lib.versionOlder version "3.0.0") [
    (fetchpatch {
      ...
    })
```
?

This is with my current observation, that this commit has not been merged into the 2.4 stable branch. So it will only be seen in 3.0 . This way it would not break and therefore, we would not be notified, but this allows us eventually to remove the patch without having to go through another staging iteration again.
