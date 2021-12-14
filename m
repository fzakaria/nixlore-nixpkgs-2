From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 build blocking release-channel for x86 users
Date: Tue, 14 Dec 2021 07:54:48 +0000
Message-ID: <150532.c993251412@nixpkgs.nixlore.dev>
In-Reply-To: <150532@nixpkgs.nixlore.dev>
References: <150532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150532#issuecomment-993251412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `firefox-esr` builds have aarch64-linux issues on all branches now (all updates get backported).  Most of build attempts get stuck when linking libxul, even when nothing else is running on that machine.  As I remember from x86, that step is single-threaded but very expensive on RAM, so I assume the builders just run out of it and "freeze".
