From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Mon, 22 Feb 2021 22:43:04 +0000
Message-ID: <100177.c783729492@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-783729492
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should get in the habit of reading release notes. NixOS won't solve this problem for you. Specific to your case, here is why you **need** to read release notes:
- You run MariaDB (or MySQL).
- MariaDB requires users to run `mysql_upgrade` after major upgrades (ie. `10.3` to `10.4`)
- Subtle yet painful-to-track-down breakage is likely to occur if you do not run `mysql_upgrade` after a major upgrade.
- NixOS will not run `mysql_upgrade` for you, ever, because it is a "dangerous" operation (can lead to data corruption) and users are **strongly** advised (by MariaDB upstream) to backup their database before running `mysql_upgrade`.

NixOS is also unable to take care of [incompatible Changes Between 10.3 and 10.4](https://mariadb.com/kb/en/upgrading-from-mariadb-103-to-mariadb-104/#incompatible-changes-between-103-and-104) for you, even if we use `stateVersion`. We mention that users of the `mysql` module should read these notes before upgrading because it is important.

---

This post hasn't solved any of your problems, but I hope it has illustrated to you why it is important to read release notes regardless of the change we're discussing here.
