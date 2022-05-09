From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Mon, 09 May 2022 04:34:23 +0000
Message-ID: <171929.c1120632189@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120632189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Torbrowser noticed the same thing, and found a way to restore the old `drmSupport=false` behavior, which they've been shipping for the last five years:

https://gitweb.torproject.org/tor-browser.git/commit/?h=geckoview-96.0.3-11.0-1&id=952eef1f393989d027fc1c4364bb6dc59d8b1f1a

## Bug 16285: Exclude ClearKey system for now
```
commit e948ae5d404321a1ed0316ffb97baf45ee0163a5
Author: Georg Koppen <gk@torproject.org>
Date:   Mon May 22 12:44:40 2017 +0000

In the past the ClearKey system had not been compiled when specifying
--disable-eme. But that changed and it is even bundled nowadays (see:
Mozilla's bug 1300654). We don't want to ship it right now as the use
case for it is not really visible while the code had security
vulnerabilities in the past.
```
