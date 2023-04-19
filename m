From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Wed, 19 Apr 2023 12:15:36 +0000
Message-ID: <226484.c1514629495@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1514629495
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ebook-viewer, I figured it was worth seeing if it starting to fail corresponds with it switching to qt6.
Commit da6eaf2dbbecc92fb76f93e8197a0ff4c560fc04 is good (the last commit it's qt5) and works fine.

It fails to launch in the commit that switches to qt6 for another reason, but a commit soon after 3303cf254cd564dcebe287cea43d5db7316da2d8 exhibits the bug described in this issue (that's the first commit after the qt6 upgrade with qtwebengine cached, and I don't feel like compiling webengine right now).

I think it's safe to say calibre's ebook-viewer has been failing in this way ever since it was upgraded to qt6. My guess would be that qt6 in nixpkgs has had this problem the entire time.

For anyone else who wants to poke at this, the repro I used for this is [here](https://github.com/euank/kitchen-sink/tree/d58cff1793776263091b86e69facf935114b717e/nix/qt6-repro); I just plugged the above nixpkgs commits into the nixpkgs input to test em.
