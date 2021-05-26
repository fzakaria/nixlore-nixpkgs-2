From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 18:38:20 +0000
Message-ID: <124210.c849026143@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-849026143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure about this patch? libm and libcrypt aren't glibc-exclusive, they're also needed on BSD systems. It would be better to have a portable test somewhere. Or just limit it to non-Darwin for now. @sternenseemann

Not entirely. I know at least that `-lm` is unnecessary for musl and assumed it was the same for `-lcrypt`. I guess it'd be safer to just disable the `-lcrypt` flag for `libc == "libSystem"`.

Happy to test other patches.
