From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: prevent duplicate path entries
Date: Mon, 23 Nov 2020 14:43:42 +0000
Message-ID: <104665.c732205828@nixpkgs.nixlore.dev>
In-Reply-To: <104665@nixpkgs.nixlore.dev>
References: <104665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104665#issuecomment-732205828
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So will this have quadratic runtime in the length of `PATH` then?

All this patch does is prevent duplicate entries on any of the path variables (`PATH`, `XDG_DATA_DIRS`, etc) used with the wrapper. It doesn't strictly limit the length of any of these paths, but at least in my testing getting rid of the duplicates fixes the length issues I've experienced (mainly with firejail).

Also it's quite harmless to remove duplicate entries from the path.
