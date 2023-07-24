From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.allUnique: init
Date: Mon, 24 Jul 2023 22:37:49 +0000
Message-ID: <239722.c1648718021@nixpkgs.nixlore.dev>
In-Reply-To: <239722@nixpkgs.nixlore.dev>
References: <239722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239722#issuecomment-1648718021
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @bb010g for continuing the discussion.

@infinisil I am not a huge fan of naming functions according to their  runtime, because no function is named like this yet. What do you think about:

-  `lib.lists.unique :: [ a ] -> [ a ]`: slow but works on items that aren't comparable
-  `lib.lists.allUnique :: [ a ] -> bool`: slow but works on items that aren't comparable
-  `lib.lists.comparableUnique :: [ a ] -> [ a ]`: fast but doesn't work on items that aren't comparable
-  `lib.lists.comparableAllUnique :: [ a ] -> bool`: fast but doesn't work on items that aren't comparable

any thoughts?
