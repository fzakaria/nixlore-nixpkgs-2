From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Thu, 06 May 2021 16:15:23 +0000
Message-ID: <121758.r653643379@nixpkgs.nixlore.dev>
In-Reply-To: <121758@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#pullrequestreview-653643379
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let me start by saying: I appreciate your effort in solving this issue.

Doing some more thinking (and talking with somebody who has an opinion on this), I'm thinking this *should* actually go into `/etc` using the module, despite your efforts to not have to touch the module 😬

My main reasoning is actually related to your first attempt using an env var -- somebody somewhere down the line might actually want to change that configuration. With the current solution, they'd have to modify the derivation to copy their configuration into `$out/etc/....`. If the module were to handle the `/etc` stuff, then all they'd have to do is `environment.etc."/etc/.....".text = ""` or `.source = ""`.

So, my suggestion amounts to the following:

* in the package itself, copy these template configurations to `$out/share/ssm-agent/...`
* in the module, add an option for these configurations and have them be symlinked into place using `environment.etc` (they should default to the template files, IMO; but they should also be nullable, e.g. `nullOr`)

Sorry it took so long to get back to you (and sorry for asking for even more effort). If you think this is too much for you to take on, I'll gladly do so (though it might be a little bit before I can). Just let me know.
