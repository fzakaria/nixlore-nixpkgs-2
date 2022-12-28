From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Wed, 28 Dec 2022 22:31:10 +0000
Message-ID: <207758.c1366961265@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1366961265
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thinking about flushRuleset I don't know if it makes sense to have it always off by default. Perhaps the default could be dynamic based on whether or not .tables is being used? Or does that make things even more complicated?
> 
> I prefer to keep it off by default. This prevents deleting tables maintained by other programs like systemd, wg-quick, etc.

Makes sense. I'll add a note to ruleset+rulesetFile that the user has to delete tables manually

> 
> There's another problem that when the user switches to a profile with firewall disabled, the `nixos-fw` table remains. Similar to this issue [web.archive.org/web/20180605181330/https://github.com/NixOS/nixpkgs/issues/27510](https://web.archive.org/web/20180605181330/https://github.com/NixOS/nixpkgs/issues/27510).

- A script that runs ExecStartPost, that has the nftables file as an argument and generates a list of deletions, stores it as /var/lib/nftables/deletions.nft by running over the nftables file with grep or something (cat nftables | grep -r "^ *table" | sed -e "s|^ *table|delete table|g" -e 's|{||g'
  - This would be hacky, maybe cause unwanted behaviour
- Make a script that greps for all delete statements, puts them into /var/lib/nftables/deletions.nft (this would be more explicit and this has the advantage of including delete statements from custom ruleset/rulesetFile)
- Or instead just write the deletions generated from .tables into /var/lib/nftables/deletions.nft

- ExecStop changed to "nft -f /var/lib/nftables/deletions.nft"

Edit: We need to store it in deletions.nft anyways, since the tables that get removed from config won't be deleted otherwise
