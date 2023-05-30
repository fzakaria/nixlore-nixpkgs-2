From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Tue, 30 May 2023 07:40:01 +0000
Message-ID: <233301.c1567924364@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1567924364
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of points:

1. there is pgtk support for emacs 28 although not officially. That being said, I was using it until emacs29-pgtk became stable enough for daily use. We could add this in as an additional option.
2. any reason that sqlite3 and webp support isn't on by default on 29+? (they are upstream)
3. xwidgets is broken with emacs29-pgtk as it depends on `withX` which is false with pgtk so the dependencies are not being added. It otherwise works fine if those dependencies are added.

As for `withX` in general, we need to decide if it means "X11R6 and nothing else" or "something X-like which also includes GTK with wayland".
