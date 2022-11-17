From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Thu, 17 Nov 2022 16:05:29 +0000
Message-ID: <107342.c1318859912@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-1318859912
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After investigating what it would take to make the `ensure*` options truly reproducible and actually enforce what they describe I came to the conclusion this is simply a bad idea because any database changes we might make can lead to data corruption and require a backup before making them - something we don't want to do every time the user does a rebuild.

Do you have a record of this investigation? Are we tracking these issues?

In this conversation, I've found
 - Some database settings not updated after creation https://github.com/NixOS/nixpkgs/pull/80447#discussion_r381637434
 - A user tried to load data (improve docs?) https://github.com/NixOS/nixpkgs/issues/109273

The community does not seem to be excited about the suggested solution, and neither am I. Nonetheless, some issues do exist, and I believe we can address them, either by reporting state problems, or by solving the problems in new and better ways.
