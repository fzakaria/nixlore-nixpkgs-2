From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Wed, 06 Oct 2021 07:56:49 +0000
Message-ID: <140619.c935691737@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#issuecomment-935691737
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorting by pname is a good idea. In principle also by tlType, but if lib.sort is stable, the order should be deterministic no matter what.

Re performance, wouldn't `genericClosure` be a lot faster?
