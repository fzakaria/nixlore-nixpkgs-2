From: "googleson78" <googleson78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Mon, 27 Mar 2023 20:22:27 +0000
Message-ID: <223390.c1485814386@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1485814386
X-GitHub-Login: googleson78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in general nixpkgs downgrading software because other distribution methods are not as fast is a bit unsatisfying.

I agree

> Additionally, I find it mighty confusing, that the stack binaries are not build with hpack version from stackage.

I agree

> If there is no better solution maybe we need to supply different hpack versions and stack with different hpack versions and the user can choose?

I would guess that if you bless the version that the official stack bindist ships, nobody would complain, except maybe a single instance of other nixpkgs stack users, after which it should be fine? I guess a more principled approach would be to instead live with this for now and wait until stack bindists bump hpack version, at which point start tracking the hpack version provided with bindists. 

> So all of this is me shouting like a five year old: “Not our fault!” The question is what to do about it.

> Have you considered using an older nixpkgs version which uses the right hpack version?

Of course I can work (and actively am working) around this. And also I do not expect that miraculously software from nixpkgs will be bug for bug compatible with official bindists. But this feels like a relatively simple(perhaps? I do not know how easy it is to have an additional `hpack` version in nixpkgs) change to make, which results in actual observable incompatibility being reduced.
