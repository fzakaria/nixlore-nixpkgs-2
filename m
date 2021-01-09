From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgresql timeout leaves postresql dead
Date: Sat, 09 Jan 2021 15:27:20 +0000
Message-ID: <92998.c757316788@nixpkgs.nixlore.dev>
In-Reply-To: <92998@nixpkgs.nixlore.dev>
References: <92998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92998#issuecomment-757316788
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the defaults are fine as they are. If you're "seriously" using a database on any distro you're expected to do some tweaking.

I have a 3 node `galera` cluster and I have added `systemd.services.mysql.serviceConfig.TimeoutSec = "infinity";` to my configurations because with a large dataset this is what upstream recommends.

Certain decisions have to be pushed onto the sysadmin... NixOS can only provide reasonable defaults - preferably from upstream.

I wish we had something like the arch wiki that was contained in the nixpkgs repo. We could write up detailed explanations like this and it would be the standard place to have a more detailed explanation of each module/package.
