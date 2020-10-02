From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS release criterias
Date: Fri, 02 Oct 2020 08:45:34 +0000
Message-ID: <99334.c702605766@nixpkgs.nixlore.dev>
In-Reply-To: <99334@nixpkgs.nixlore.dev>
References: <99334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99334#issuecomment-702605766
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to start discussion about what needs to be a part of the criteria for releasing NixOS.

Overall, my opinion on these is perhaps disappointing.  If noone fixes a thing, it won't work, regardless of whether we somehow defined it as a priority.

We have `meta.maintainers` who make a promise to keep a package in shape (if I simplify it); I do believe that includes QA.  They should get notified when the package has problems or that a release is coming to put in extra effort, though the release schedule has been very predictable for years.  The field easily supports teams etc. (used e.g. for gnome IIRC)  If the maintainers don't keep up, we most likely don't want a one-off fix but to find new/additional maintainer(s); we could have some announcement workflow for such occasions.

Perhaps we should somehow refine this maintainership concept of ours?   We surely don't want "release criteria" to hold **only** during the moment a release is announced.

As for tiers, we already do have a higher tier: the channel-critical set of builds/tests.  (Note: even tests support the `maintainers` field).  Some people notice that it's relatively small.  My take: if the respective maintainers (promise to) keep a package/test in very good shape and fix blockers _quickly_, by all means make it channel-blocking (perhaps except some very special cases).  The -small channels could be thought of as an even higher tier, though they have a rather specific focus: quick propagation of security fixes to servers.  In case the maintainers can't keep this promise, after some time there will obviously be no choice but to demote the package and keep the channel going, but that's just how it is.
