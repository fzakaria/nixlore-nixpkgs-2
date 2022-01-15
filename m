From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: don't chown secrets until dynamicuser issue is resolved
Date: Sat, 15 Jan 2022 14:59:23 +0000
Message-ID: <155075.r853555453@nixpkgs.nixlore.dev>
In-Reply-To: <155075@nixpkgs.nixlore.dev>
References: <155075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155075#pullrequestreview-853555453
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This just reverts a change that silenced a warning -  `/run/${RuntimeDirectory}` still has the correct permissions to my knowledge (can you confirm this @mic92?). This is the exact same diff I originally applied locally in response to encountering the error, so lgtm! The fact that it currently fails in such a way without any indication to the user of what the real problem is (and led me to make false assumptions about systemd) really sucks. You would think systemd would provide something like $UID to pre-exec hooks to prevent this from being a problem...

That said, \*shrug\*, now that we know what the problem is and how to work around it, it seems likely that more services are unknowingly affected - and the root cause should definitely be fixed more generally such as via the linked PR.

Reviewed-by: arcnmx <arcnmx@users.noreply.github.com>
