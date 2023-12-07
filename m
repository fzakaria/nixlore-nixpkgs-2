From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Thu, 07 Dec 2023 20:05:18 +0000
Message-ID: <243169.c1846032122@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1846032122
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] security.ipa also uses this format

Huh, I didn't know that. If other related security programs are reusing this format as well, maybe it actually would make sense to put it into `pkgs-lib`?

> It just says they must occur at the beginning of a line, as far as I can see

Right, I think I misread it. But it also says "*Included profile files are syntactically independent of their parents, so each included file must begin with a section header.*", so I guess it doesn't really matter? Feel free to move it back to the bottom if you feel like it's more natural.

> what do you think about removing the inner attrset for the actual config and instead using freeformType in the submodule to flatten the structure?

Sounds great!
