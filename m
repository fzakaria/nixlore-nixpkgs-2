From: "dpatterbee" <dpatterbee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Fri, 05 Jan 2024 20:55:17 +0000
Message-ID: <241247.c1879246323@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1879246323
X-GitHub-Login: dpatterbee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change broke the transmission module when `webHome` is not set because we now set `TRANSMISSION_WEB_HOME=` in that case. According to [the docs](https://github.com/transmission/transmission/blob/646883174b2a589834e1e70838de66df0ccbcba4/docs/Environment-Variables.md?plain=1#L11), transmission will use that env var if it is set - not if it is nonempty. It broke my transmission install at least and setting `webHome` fixed it.

I think the solution here is to set a default for the path, something like `pkgs.transmission + /share/transmission/web`.

Let me know if I should raise an issue for this.

@al3xtjames @doronbehar
