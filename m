From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{polkit,systemd-coredump}: guard static gid behind state version
Date: Sun, 26 Feb 2023 03:04:38 +0000
Message-ID: <217785.c1445256735@nixpkgs.nixlore.dev>
In-Reply-To: <217785@nixpkgs.nixlore.dev>
References: <217785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217785#issuecomment-1445256735
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also note that this does not *fix* the problem of warnings appearing, it just pushes it further into the future when nobody remembers any more what happened here (and the history won't really tell them). stateVersion does need to be changed occasionally, e.g. for database servers, and those will get blasted with warnings when they eventually make a jump.

ioo neither this nor the preceding PR should've been merged in the absence of strong reasons why a globally reserved gid for these is *required*
