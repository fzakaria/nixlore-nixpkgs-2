From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nitter: many profiles fail to load with "Invalid unicode byte sequence"
Date: Mon, 16 May 2022 01:08:38 +0000
Message-ID: <169525.c1127113254@nixpkgs.nixlore.dev>
In-Reply-To: <169525@nixpkgs.nixlore.dev>
References: <169525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169525#issuecomment-1127113254
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually still a problem (my previous confusion about it being fixed being due to redis caching profiles from a good version of nitter when I ran a bad version), and I narrowed it down to the `jsony` version in nixpkgs being out of date.  We are missing https://github.com/treeform/jsony/commit/d0e69bddf83874e15b5c2f52f8b1386ac080b443, which is used upstream in nitter.  I will fix this.
