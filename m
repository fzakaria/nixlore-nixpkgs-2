From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 15 Mar 2022 19:50:09 +0000
Message-ID: <164163.c1068402904@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1068402904
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to have `makeWrapper` detect an existing wrapper script, and copy and then edit it instead of double wrapping it?

I thought about this some time ago and eventually dropped the idea, but I can't remember why precisely. I think it felt like a layer violation because a wrapper (much less a wrapper builder) shouldn't have to know about the thing it's wrapping (imagine that the wrapped program is a mutable path like `/run/current-system/sw/bin/foo`, or somehow hasn't been built yet).

It would probably fix argv0 issues if done correctly, but doing it correctly doesn't seem significantly easier than this PR, and I think binary wrappers are a cleaner solution for now.

(Also note there's https://github.com/NixOS/rfcs/pull/75 roughly going in that direction)
