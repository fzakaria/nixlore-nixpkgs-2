From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Sat, 24 Apr 2021 03:58:09 +0000
Message-ID: <120141.c826029498@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-826029498
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think there was no intention to enable experimental features for `nixUnstable`. As I understood, the idea of @edolstra was to have another attribute like for example `nixExperimental` with all experimental features enabled by default.

Considering all concerns that have been expressed in this thread so far, what do you guys think about the following?:

- `nixUnstable`: Nix unstable unchanged
- `nixExperimental`: Nix unstable, with all experimental features enabled
- `nixFlakes`: Nix with the minimum experimental features enabled that are necessary to use flakes comfortably

We could make `nixFlakes` an alias for `nixExperimental`. But maybe nix will introduce features in the future that break flakes, so we might be better off just enabling nix-command and flakes for `nixFlakes`?
