From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Tue, 22 Mar 2022 21:40:46 +0000
Message-ID: <165327.c1075671549@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#issuecomment-1075671549
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have a way to test if this invalidates any other hashes in nixpkgs?

Look at the source while assuming `relative == null` and `preIncludes == []`. The only difference is that now `extraPrefix` is escaped, which from a look at `rg extraPrefix` doesn't change anything. (~Well, and `lsdiff -p1` but that doesn't do anything if there are no includes.~)
