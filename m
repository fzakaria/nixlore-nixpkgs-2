From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Mon, 06 Jul 2020 23:09:40 +0000
Message-ID: <92520.c654507861@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-654507861
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So "just" the normal trailing newline, but perl assumes it is another line with content?

No, then all is fine -- I just wanted to double-check whether you had `\n\n` at the end of your files, because that would have really confused me.

The issue you had is handled by the second part of the fix:

> Further, ensure that `extraGrubInstallArgs` defaults to the empty array if its key is not present in the `jsonState`.

which was just a logic mistake I made before.
