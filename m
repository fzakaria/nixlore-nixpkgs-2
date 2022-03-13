From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: ignore lines which have 'preserve, reason:' in them
Date: Sun, 13 Mar 2022 21:30:14 +0000
Message-ID: <162511.c1066185808@nixpkgs.nixlore.dev>
In-Reply-To: <162511@nixpkgs.nixlore.dev>
References: <162511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162511#issuecomment-1066185808
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i should have made time to post all my thoughts before

`preserve, reason:` is definitely better than `keep`; i feel like it would be good to explicitly document the requirements of the file format that's being successively invented with the edits to remove-old-aliases.py, though

otherwise, you end up with people viewing the "added xxxx-xx-xx" comments as purely a convention that only needs to be human-readable – and to some degree you probably get that anyway, so _imo_ it would be useful for something, whether that be remove-old-aliases.py or something that's run more regularly, to check for and complain about parts of the file that it doesn't understand. there are currently* several lines with no added-date at all, and several more with dates that are invalid for one reason or another (e.g. not in ISO format, or a date that doesn't exist, or punctuation next to the date), and those will all just be silently ignored at the moment.

*or, were when i checked last week, there may have been a PR to fix them since

anyway, i don't want to derail this PR any more than i already have; lgtm
