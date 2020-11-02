From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backintime-qt4: unbreak
Date: Mon, 02 Nov 2020 05:04:31 +0000
Message-ID: <102417.c720237539@nixpkgs.nixlore.dev>
In-Reply-To: <102417@nixpkgs.nixlore.dev>
References: <102417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102417#issuecomment-720237539
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> On Nov 1, 2020, at 10:57 PM, freezeboy <notifications@github.com> wrote:
>
> ﻿
> true for the substitute I can remove it
> but the install are ... in $out, so what is the problem?
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
/nix/store/etc/dbus... is a path pointing inside the store but should not be valid to use. This may work poorly for builds without sandboxing. I’m also not sure how this doesn’t fail in the sandboxed build.

On the other note, if backintime-common is not usable without backintime-qt4, we could delete them as broken.
