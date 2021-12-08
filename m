From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Wed, 08 Dec 2021 10:04:29 +0000
Message-ID: <104457.c988669563@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-988669563
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I had another look just now -- in my case, all test failures are due to the presence of a mounted btrfs filesystem, and the absence of inline-c which makes public-inbox fallback to chattr, and the fact that chattr is absent (and chattr +C (nocow) doesn't work on tmpfs anyway so adding it doesn't help)

kludging the build with a patch that removes this part of the code makes tests pass, but I'd rather disable the tests in practice; I think it's bad test and not bad code.
Making inline-c work would also very likely work but I didn't look at how to do that.

With that fixed I have no test failure anymore, so I'd say this is different from what @Infinisil  and ofborg experience -- would need you two to have a closer look :/


I'll reply to the mailing list with my own error details.
