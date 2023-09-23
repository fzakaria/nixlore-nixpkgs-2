From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Netdata, since v1.41.0, includes a new, non-free version of the dashboard
Date: Sat, 23 Sep 2023 20:58:10 +0000
Message-ID: <256964.c1732407913@nixpkgs.nixlore.dev>
In-Reply-To: <256964@nixpkgs.nixlore.dev>
References: <256964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256964#issuecomment-1732407913
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, I missed this, this is sad.

Le sam. 23 sept. 2023 à 22:37, Ratchanan Srirattanamet <
***@***.***> a écrit :

> (Apology for the kind label, I'm just unable to find the right one (or the
> right template) for the licensing issue.)
>
> Starting from version 1.41.0, Netdata has started to include their new
> agent dashboard - the so-called Cloud UI (or sometimes v2) [1]. This,
> however, is distributed under a different license than the rest of
> Netdata - the Netdata Cloud UI License v1.0 (NCUL1) [2].
>
> This license restricts the use of the software, allowing it "only to
> interface with the licensor's other software components". Moreover, the UI
> itself is
> distributed in the minified form. This makes this license non-free.
> Luckily, the license does not restrict the redistribution, so NixOS is
> probably not in a legal trouble just yet (disclaimer: IANAL).
>
> The old versions of dashboard is still distributed with Netdata. To the
> best of my knowledge, the old version of the dashboard is still
> distributed under GPL-3+. Users can choose to go to the old (so-called
> v1) dashboard by going to e.g. http://localhost:19999/v1/.
>
> As a related issue, also since version 1.41.0 Netdata will, by default,
> download the latest version of the Cloud UI from their server to the
> browser, falling back to the local copy of the UI distributed with
> itself if it fails to do so.
>
> So, in this case, I believe it's possible for NixOS to remove the new
> UI from its build. The relevant code will have to be patched so that it
> redirects the the v1 version of dashboard.
>
> I plan to solve this by using fetchFromGitHub's postFetch to remove the
> source code for the new dashboard, then provide a patch (potentially
> upstreamable) to disable the build of the v2 directory using a
> configuration flag. I also plan to build the v1 dashboard from source [3]
> since it'll help us comply with its GPLv3 license. Is postFetch
> acceptable for making the source derivation free from non-free content?
>
> [1]
> https://github.com/netdata/netdata/releases/tag/v1.41.0#v1410-one-dashboard
> [2] https://github.com/netdata/netdata/blob/master/web/gui/v2/LICENSE.md
> [3] https://github.com/netdata/dashboard
> Notify maintainers
>
> @RaitoBezarius <https://github.com/RaitoBezarius>
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/256964>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDF2C2GLSJYVV23PHLX35CBLANCNFSM6AAAAAA5ENS2XE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
