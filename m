From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 09 Dec 2021 11:49:32 +0000
Message-ID: <104457.c989780496@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-989780496
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think public-inbox has a real problem with zfs (see my last email from earlier today on the list: https://public-inbox.org/meta/20211208010730.f47xxgzj53nwgvja@sourcephile.fr/T/#mc5a04b32893bc1bdb8caede99e03a39f529d43b0 )
and we shouldn't try to just disable tests around it.

lei-auto-watch basically has the same pattern as lei_to_mail, rename a file to cur and find files there, but there's no files in cur because renameat with NOREPLACE failed and there was no fallback as zfs returned EINVAL instead of ENOTSUP (could very well argue the bug is in zfs there...)
I've suggested a patch to make renameat failback in case of EINVAL as well, it might be worth testing, but I think we can wait for the maintainer's answer first.
