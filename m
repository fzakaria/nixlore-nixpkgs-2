From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: merge concatMapAttrs recursively
Date: Tue, 20 Dec 2022 03:05:10 +0000
Message-ID: <206965.c1358776947@nixpkgs.nixlore.dev>
In-Reply-To: <206965@nixpkgs.nixlore.dev>
References: <206965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206965#issuecomment-1358776947
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also skip ahead to the `concatMapAttrsRecursiveUntil` variant, because recursive merging/updating without knowing the meaning of the attrsets is bad.
For example, you might accidentally merge packages, where an attribute that's unique to the lower package ends up in the end result that's mostly the upper package. Good luck figuring out that bug.
