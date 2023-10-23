From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Mon, 23 Oct 2023 22:08:20 +0000
Message-ID: <252071.c1776098891@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1776098891
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree with you Ma27.

Le lun. 23 oct. 2023, 22:02, Maximilian Bosch ***@***.***> a
écrit :

> I agree with @roberth <https://github.com/roberth>'s suggestion about a
> state management solution in the longterm, however
>
>    - ensureUsers is broken for quite a bunch of services apparently on
>    master
>    - a new NixOS release is knocking on the door
>
> so we'll need a solution.
>
> Unless we go for a full revert this is IMHO the most reasonable
> solution[1] as it doesn't expand on the problematic ensure* approach.
>
> I think I prefer ensureUsers and ensureRoles separated, DBA PGSQL people
> knows what it means and how it differs, also it's synced with upstream docs.
>
> Just to be clear, you mean the way it's currently implemented in this PR,
> correct? If yes, I agree.
>
> Inventing our own names means that everyone has to map the NixOS names
> onto the Postgres names when reading upstream docs and that seems like a
> very bad idea. And roles is the correct term for what we want to do now.
> Finally, I wouldn't want to bikeshed ensureUsers and block this PR on
> that now (and in the future the time is probably better invested into
> alternatives).
>
> [1] Though an even simpler solution would be to unconditionally add the
> CREATE permission to restore the pre-15 behavior.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1776016327>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDLNCJ64EHZWJS5VALYA3LPPAVCNFSM6AAAAAA4CINM5OVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTONZWGAYTMMZSG4>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
