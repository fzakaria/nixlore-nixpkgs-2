From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Sun, 08 Jan 2023 14:02:34 +0000
Message-ID: <209375.c1374843987@nixpkgs.nixlore.dev>
In-Reply-To: <209375@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#issuecomment-1374843987
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [lazy trees PR](https://github.com/NixOS/nix/pull/6530) is the only known case where this could happen:

How about a store path and a non-store path? I would usually consider these to have a sufficiently different meaning that `/` as a common ancestor doesn't make sense. However, forcing this restriction here may make the function less useful. It seems that the caller should validate `ancestor` themselves most of the time.

(not suggesting a change, but it may be relevant for docs)
