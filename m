From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Tue, 13 Oct 2020 19:30:06 +0000
Message-ID: <98611.c707960426@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-707960426
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/7e757502e95a2a22522151f9036da7db161f0ef9/pkgs/development/tools/build-managers/bazel/update-srcDeps.py
is parsing the entire WORKSPACE file, so it is indeed a superset. It could
probably just read  additional_distfiles from bazel, but I'm not interested
in pursuing this further.

On Tue, Oct 13, 2020 at 3:17 PM Profpatsch <notifications@github.com> wrote:

> If you look into the code definition there’s an update which the
> maintainers run when updating bazel:
>
> https://github.com/NixOS/nixpkgs/blob/7e757502e95a2a22522151f9036da7db161f0ef9/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix#L290-L297
>
> it will use the exact version of the WORKSPACE from that release, so it
> should always correspond exactly to it.
>
> On Tue, Oct 13, 2020 at 7:00 PM Marco Farrugia <notifications@github.com>
> wrote:
>
> > Nixpkgs' list of bazels' dependencies is different from upstream's, but I
> > assume ours is a superset so it's not a real problem.
> >
> > On Tue, Oct 13, 2020 at 12:43 PM Profpatsch <notifications@github.com>
> > wrote:
> >
> > > And a random notes from this escapade, but
> > > https://github.com/bazelbuild/bazel/blob/master/WORKSPACE#L144-L308
> > looks
> > > a little different from
> > >
> >
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/bazel/bazel_3/src-deps.json
> > > so one of them is probably wrong :)
> > >
> > > I nearly missed this, but I don’t understand what you mean by that? Can
> > > you elaborate?
> > >
> > > —
> > > You are receiving this because you authored the thread.
> > > Reply to this email directly, view it on GitHub
> > > <https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-707868967>,
> or
> > > unsubscribe
> > > <
> >
> https://github.com/notifications/unsubscribe-auth/AAROG6F5VMZVJSVOIONASLDSKR7RTANCNFSM4RXYWHGQ
> > >
> > > .
> > >
> >
> > —
> > You are receiving this because your review was requested.
> > Reply to this email directly, view it on GitHub
> > <https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-707879911>, or
> > unsubscribe
> > <
> https://github.com/notifications/unsubscribe-auth/AAYB5ZUXBM6WAQCXE3GHUOTSKSBRLANCNFSM4RXYWHGQ
> >
> > .
> >
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-707954213>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAROG6GO4XX4Y4KCUDPA5MDSKSRWJANCNFSM4RXYWHGQ>
> .
>
