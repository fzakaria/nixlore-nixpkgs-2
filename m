From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Wed, 02 Feb 2022 09:40:18 +0000
Message-ID: <157287.c1027750572@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1027750572
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @etu Are you aware of a use case where `--set-default` would cause an issue ? It seems that the issue detailed in #127677 won't happen with the suggested fix.

I'm not aware that it would case an issue, but we weren't aware that `--prefix` would either, hence the revert.

So I think all of us is a bit cautious about this change due to previous issues. We need to test this carefully.

Nowadays we have test cases on PHP that covers both FPM/Apache and CLI use cases to import modules. I'm thinking maybe we should have a testcase regarding this issue as well, just to have a case that can break.
