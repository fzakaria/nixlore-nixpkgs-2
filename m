From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 00:19:59 +0000
Message-ID: <173949.c1179440984@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1179440984
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the code. The new changes break zero-padding out into `toIntBase10` however the added tests revealed some edge cases that `toInt` wasn't addressing. 

To resolve this I've added whitespace trimming to `toInt` and added a check for leading zeroes so that when users encounter the zero padding-octal ambiguity the situation is clear.
