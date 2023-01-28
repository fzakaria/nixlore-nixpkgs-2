From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Sat, 28 Jan 2023 19:42:17 +0000
Message-ID: <192197.c1407471810@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1407471810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like seeing this change and generally more often depending on `lib.meta.availableOn` for compile options because if we adjust platforms for a package we can silently disable features in other packages which where before expected to be enabled. This can't be easily be caught in review and I am expecting this to be the cause of unexpected breakages in the future.

I'm worried about package options that look at `meta.broken`, but I don't expect this to be a problem for `meta.platforms`, because as long as we're maintaining the conventional meanings of `platforms` being "where **should** this package work?", and broken being "where is this package not working because of bugs?", the only situation where we remove a platform from `meta.platforms` should be when we discover that the package doesn't work on that platform and was never intended to.  In that case, disabling downstream optional features is exactly what we'd want to happen.
