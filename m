From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gns3: fix build and crash
Date: Wed, 24 Jun 2020 17:44:38 +0000
Message-ID: <90631.c648967595@nixpkgs.nixlore.dev>
In-Reply-To: <90631@nixpkgs.nixlore.dev>
References: <90631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90631#issuecomment-648967595
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason it doesn't crash sometimes might be due to the missing QT5 dependency being accessible system-wide already because of another package the user installed.

Yeah and in my case it probably only crashed when those dependencies where incompatible or something like that.

> IMO having to download 1.5GiB (though I only had to download a few MiB) is a lot better than having the application crash on you, needing to google a Nixpkgs issue with a solution and then having to install qt5Full manually.

Agreed, I'm mostly concerned that the whole packaging is a bit broken atm (`wrapQtAppsHook`, etc. would be better; see https://nixos.org/nixpkgs/manual/#sec-language-qt).

> If we find the actual dependency later, we can reduce the closure size again.

Yeah, that'd be best. But since I also lack time to investigate atm I pushed your commit for now: 0eaec4dee272d9dc67cee9599a41fcac1039845a (and backported in 6460602eec5ced5b9720f4d9fdb0dd717b89b4fd).
(I waited for the merge of staging as testing with `qt5Full` required too many rebuilds when I tried it and things where broken anyway.)

Closing this PR then as all changes are merged. Thanks!
