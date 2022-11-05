From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Sat, 05 Nov 2022 00:22:25 +0000
Message-ID: <199599.c1304354155@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1304354155
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm now looking at `make_caps_ambient` to see if it can be replaced with something that just looks at current capsets. If (as I suspect) that is infeasible, I will look into similarly building the capabilities that have to be elevated to ambient into the wrapper (which will also fix the TODO around `CAP_SETPCAP`), so that we can stop trying to look at own binary file at all. That will, I hope, make it clear that we don't need to make most of the assertions we currently do.
