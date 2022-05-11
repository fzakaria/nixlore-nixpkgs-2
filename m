From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on slow ./configure
Date: Wed, 11 May 2022 04:56:48 +0000
Message-ID: <172133.c1123186277@nixpkgs.nixlore.dev>
In-Reply-To: <172133@nixpkgs.nixlore.dev>
References: <172133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172133#issuecomment-1123186277
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In practice, explicitly stating values in `config.site` prevents them from
running checks, and immediately stashes values in the cache.

The critical difference being that you are operating through the intended
interface, and significantly reduce your chances of crashing on differing
macro serials or modifications that depend on the cache's internal privacy.

Keep in mind that there are technically no "public/private" interfaces in
autoconf aside from naming conventions and pattern exclusions. While you
certainly can hack around on a particular package's cache to work around an
issue - you are wading into dangerous waters. Projects modify and override
autoconf macros all the time, and this approach amounts to an API conflict
with in those cases.

Even if you match the autoconf version exactly, you have no guarantees
about how other autotools or a project may have overridden macros.

On Tue, May 10, 2022, 11:47 PM Dmitry Bogatov ***@***.***>
wrote:

> But how config.site is going to help my cause?
>
> As far as I can tell
> <https://www.gnu.org/software/automake/manual/html_node/config_002esite.html>,
> config.site are not about caching, they are about shared configuration,
> moral equivalent of /etc/portage/make.conf in Gentoo or stdenv in nixpkgs.
>
> You are welcome to join discussion in #172395
> <https://github.com/NixOS/nixpkgs/pull/172395> and elaborate on what can
> go wrong with my current approach of caching results of standard
> autoconf/gnulib checks.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/172133#issuecomment-1123182272>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA3ORYQWKFREYCSGQRLCCODVJM3VHANCNFSM5VNELWUA>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
