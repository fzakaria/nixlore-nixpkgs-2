From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sun, 26 Jun 2022 16:55:26 +0000
Message-ID: <173949.c1166586811@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1166586811
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we simplify the code? I think it is quite complex for what we try to achieve.

I'm not sure we can. 

At it's core we are just doing a regex parse (it only needs to be one but it's currently two for ease of readability) and a conditional switch. We could split it up into smaller regex operations (strip whitespace then parse) but I don't think that'd improve the measurably improve the clarity.

The true solution here would be to fix the underlying parse function but since it's a json parser and not an actual number parser, there's not actually anything wrong at that lower level.
