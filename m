From: "metiulekm" <metiulekm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Fri, 12 May 2023 15:20:43 +0000
Message-ID: <231301.c1545914282@nixpkgs.nixlore.dev>
In-Reply-To: <231301@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#issuecomment-1545914282
X-GitHub-Login: metiulekm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like the culprit is this:
1. The new version uses another module here <https://github.com/ryanoasis/nerd-fonts/blob/04e42c1c69b8d74fbbd55c126a2ee6f42d5cbbd9/font-patcher#L41>. This module is not available in our package. Hence, `FontnameParserOK` is set to false.
2. We go into the argument setup here <https://github.com/ryanoasis/nerd-fonts/blob/04e42c1c69b8d74fbbd55c126a2ee6f42d5cbbd9/font-patcher#L1950>. Note that `logger` is not available yet.
3. We get here: <https://github.com/ryanoasis/nerd-fonts/blob/1be89753e122894d584e4746826dca7b3f39a406/font-patcher#L1880>. `FontnameParserOK` is false, and the default value of the other variable is 1, so we get inside and call the `logger`, which fails.

Now that would be a fatal error regardless, so the right solution is probably to make `bin/scripts/name_parser` available. The fact that `logger` is called is an upstream bug, but hopefully it's not that important.

The `name_parser` module had also been imported in 2.2.2, but there the defaults were different and did not use it.
