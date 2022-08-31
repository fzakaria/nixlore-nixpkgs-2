From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Wed, 31 Aug 2022 23:05:48 +0000
Message-ID: <188863.c1233532514@nixpkgs.nixlore.dev>
In-Reply-To: <188863@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#issuecomment-1233532514
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be ready for an initial review now. Short explanation of the reasoning for the initial commits.

[wordpress: add update script](https://github.com/NixOS/nixpkgs/pull/188863/commits/0eebb331056bf452697ee7d8881dba80292e98df)
Make it possible to autoupdate as this is not possible currently.
 
[nixos/wordpress: Recommend wp4nix for packaging themes and plugins.](https://github.com/NixOS/nixpkgs/pull/188863/commits/75aafe576fb8591c6f9688798861389fb81b3fb0)
Packaging using the zip archives doesn't work as some plugins/themes update their contents without bumping the version. This fails to verify the hash then if not in cache already.

[nixos/wordpress: Fix loosing theme and plugin settings on update.](https://github.com/NixOS/nixpkgs/pull/188863/commits/a45772c7371cfa6c307c36a5f5d98f7aa49005ea)
See details in release notes. I couldn't find a plugin/theme that is broken *now* but I know that the official theme *was* broken. I assume there exist more plugins/themes that are broken but it's not really possible to find them automatically.
 
[wordpress-core: init](https://github.com/NixOS/nixpkgs/pull/188863/commits/63c4bd3e07bdc6fe7a4b1426ecbfe560d5892320)
Remove the builtin themes and plugins to reduce attack surface, reduce unused plugins/themes and allow updating the builtin ones.

[nixos/wordpress: Use separate database for each wordpress instance](https://github.com/NixOS/nixpkgs/pull/188863/commits/58a4f0b116a95b1c6c263405c973358a09d6933d)
Prevent multiple sites accidentially running from the same database. This also intentionally forces people to read the release notes to note the other breaking change that can lead to subtle breakage. I know that this is a bit weird way to do this but I think this change is useful in any case and the other change can break really subtly but I think is really necessary to do. Doing it in a more backwards compatible way is too complicated in my opinion and also doesn't make much sense as it would still break when updating themes or plugins then anyways.
