From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Re-enable database encryption, fixes SQLCipher
Date: Wed, 14 Apr 2021 00:23:52 +0000
Message-ID: <117555.c819134138@nixpkgs.nixlore.dev>
In-Reply-To: <117555@nixpkgs.nixlore.dev>
References: <117555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117555#issuecomment-819134138
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for not replying btw. I did take a closer look but couldn't come up with a solution I really liked (need to state that I hate Signal-Desktop's way of dealing with user data...).

No worries, IMHO, there should be some announcement à la Archlinux breakage to provide user data migration and tooling. Losing data with Signal is too easy and that's a problem.

> > It will cause a SQLITE_NOTADB at startup, IMHO a good way to do this would be to wrap signal-desktop with a preStart script which would test if it's encrypted using ~/.config/Signal/config.json-key, if so, it would let it alone, otherwise, it would take a "backup" and attempt a re-encryption using ATTACH SQLCipher features and then continue startup.
> 
> Automatic re-encryption and a backup sounds like our best shot but it's likely a bit trick to implement and especially to test properly. An alternative would be to check if the DB is unencrypted and print instructions + link to an issue instead of launching normally (but at that point it seems only slightly better than Signal-Desktops error message as it requires staring Signal-Desktop via a terminal or using another method to get the console output).

Agreed. Now, we have something like `stateVersion` especially for this case AFAIK. So it's possible to *not encrypt* old states and provide by default encryption for new states, that would make this PR mergeable without any consequence and then we will all the warnings we can regarding this matter of fact.

> Anyway, unfortunately there's no solution that I'm really happy with and I'm happy with the currently unencrypted DB but then again it could break again at any time due to Signal-Desktop, SQLCipher, or Tracker3 changes. I'll unassign myself form this issue in case anyone else would like to take point.

Understood, I still think this PR is really needed as Signal might in a future update breaks everything and use a feature that require absolutely SQLCipher and everyone's state will just go into VeryWrongState™ and it will be definitely not funny.

Anyone I can ping regarding this?
