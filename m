From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Mon, 06 Jun 2022 18:29:47 +0000
Message-ID: <168413.c1147754769@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1147754769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If file is now in stdenv does this mean that it can be removed from mingw [stdenv/cross](https://github.com/NixOS/nixpkgs/blob/766f5ffb761bc916ea0f270f472d04ab30664d52/pkgs/stdenv/cross/default.nix#L88)?

Yes.  Thanks for noticing this.

I will take the blame if removing it breaks the world: #176597  

Side question: are there any tools to make it easier to trace the provenance of a line of code using `git blame` when it has been moved around by refactoring commits?  Sort of like `git rebase --continue` where you're alternating between the tool doing as much as it can before stopping for human assistance.  Just using `git grep` doesn't work too well because the search string might change a few times during the search as refactoring alter the identifier names change (due to refactoring).
