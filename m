From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: fix installPhase bug skipping hooks
Date: Wed, 30 Dec 2020 19:17:06 +0000
Message-ID: <107967.c752729379@nixpkgs.nixlore.dev>
In-Reply-To: <107967@nixpkgs.nixlore.dev>
References: <107967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107967#issuecomment-752729379
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, yes, it is; whenever you clobber one of the phases like this, you have to run the hooks, e.g.:
https://github.com/NixOS/nixpkgs/search?q=runHook

Generally, in most cases, you can avoid this hassle by putting the package's customization into one of the `preX` or `postX` hooks, but in this particular case we actually *do* want to clobber the default `installPhase`.
