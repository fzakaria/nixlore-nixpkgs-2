From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten condition for inhibit_libc=true
Date: Wed, 12 Jul 2023 20:37:56 +0000
Message-ID: <241206.c1633183926@nixpkgs.nixlore.dev>
In-Reply-To: <241206@nixpkgs.nixlore.dev>
References: <241206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241206#issuecomment-1633183926
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why the change is needed?

Because what the comment says and what the code does are not the same.  One of them must change.  If you prefer to change the comment please submit a PR that explains why we `inhibit_libc` in such a huge class of situations.


> If it does then I suggest update the the description to say so.

I think it's the other way around -- right now we have this `inhibit_libc=true` with no description of why it's there (except if `stdenv.cc.isClang`).


> Does it fix anything?

Yes, right now there's no way to *not* turn on `inhibit_libc` for the first-stage cross compiler, like #241208 does.

`inhibit_libc` doesn't just prevent `gcc` from using the `buildPlatform` headers -- it prevents it from using *any headers at all*.  So if we already have the `targetPlatform` headers, this `inhibit_libc` is blocking us from being able to use them.
