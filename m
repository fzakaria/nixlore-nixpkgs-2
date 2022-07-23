From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 03:16:14 +0000
Message-ID: <182405.c1193047931@nixpkgs.nixlore.dev>
In-Reply-To: <182405@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#issuecomment-1193047931
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's two more small changes (one formatting related, and one commit ordering related) that would be beneficial. I'm going to try to walk you through doing a rebase, so you can get an idea for what they look like.

1. Add a newline between lines 3 and 4 of the package, so there's a space between the attrset and the `mkDerivation` call. (This is standard formatting if you look around)
2. Commit this change, the message doesn't matter
3. Run `git rebase -i 9a56cdb0c9519dee20f0c9e7572efd45df7c631e`
4. In the editor that opens, you should see three `pick` lines associated with your two commits. Swap the order of the first and the second, so the maintainer addition is first, and the package addition is second
5. On the third line, for your formatting fixup, change `pick` to `fixup`, so the order is pick `maintainers: ...`, pick `furtherance: init at ...`, and then fixup `...`
6. Save + close the file, and Git should say that the rebase was successful
7. Force push
