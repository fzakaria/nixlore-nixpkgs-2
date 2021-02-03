From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 18:33:08 +0000
Message-ID: <111785.c772726521@nixpkgs.nixlore.dev>
In-Reply-To: <111785@nixpkgs.nixlore.dev>
References: <111785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785#issuecomment-772726521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a few package I don't like to touch
- <s>holidays' latest release supports python2 and therefore pins and old convertdate version https://github.com/dr-prodigy/python-holidays/issues/406</s>
- linode-api is also stuck with some legacy python2 compat and the repo has very odd versioning (v4.x from 2018 and 3.2 from 2020, see https://github.com/linode/linode_api4-python/releases cmp page 1 and 3) @GlennS maybe you can look into this?
- python-telegram-bot uses a vendored urllib3 package and complains about it, when I enable tests …
- plexapi has `checkInputs` but doesn't find any tests, I tried enabling them but apparently they want to connect to a plex instance? This package needs some love @colemickens

Some update are already in progress:
- pillow #111655
- sqlalchemy #111653
- py-cpuinfo #111694

The rest should be covered in this PR.
