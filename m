From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baloo: patch to support btrfs better
Date: Fri, 30 Jun 2023 02:42:05 +0000
Message-ID: <238872.c1614036192@nixpkgs.nixlore.dev>
In-Reply-To: <238872@nixpkgs.nixlore.dev>
References: <238872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238872#issuecomment-1614036192
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc: @NixOS/qt-kde 

Just to add a little context (and because I'm tired of waiting for a number of KDE bits to recompile on updates), I think we should move ahead with merging this despite it not being upstream yet.

Pros - the experience out of the box for users on btrfs is *much* better:
 - no constant reindexing 
 - no duplicate results
 - no phantom results left behind after the file is deleted

Cons:
 - there might be some corner cases where baloo isn't indexing. One example given is mounting 2 file system images with similar FS id. I would argue that that is so niche so as to not matter

In conclusion, this is a definite quality of life improvement.
