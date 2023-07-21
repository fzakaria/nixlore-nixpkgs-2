From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:25:24 +0000
Message-ID: <244696.c1646253216@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1646253216
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say the regular update is worth it, but I'm not sure about the `MIN_TIMESTAMP` stuff, since it might break other tree-sitter consumers

What's the breakage you're anticipating?

I'm worried about relying on manually updating these hashes, since it'll just get overwritten to the old hash the next time someone runs the script. I agree that choosing the timestamp is a bit arbitrary, but fairly good bet that tree-sitter grammars tagged before a backwards-compatibility breaking release will be broken, right?

Edit: Unless we're concerned that there are people who are using an older version of nvim with these grammars? But I assume that's not an issue since nixpkgs is internally consistent here?
