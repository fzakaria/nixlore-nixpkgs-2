From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg: DBG: chan_4 [pinentry to agent_genkey] <- ERR 67108949 No pinentry <GPG Agent>
Date: Fri, 13 Jan 2023 10:04:45 +0000
Message-ID: <210375.c1381589352@nixpkgs.nixlore.dev>
In-Reply-To: <210375@nixpkgs.nixlore.dev>
References: <210375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210375#issuecomment-1381589352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the socket of gpg-agent used? Is gnupg creating an extra directory with a hash inside /run/user/$USER/gnupg?

I debugged such a case, where the GNUPGHOME env changed the socket location those not finding gpg-agent and starting it's own which can't find pinentry, recently. There is no easy fix to this other than symlinking the socket, changing the location in all unit files or reverting to the default gnupg home directory.
