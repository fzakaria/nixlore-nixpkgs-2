From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Tue, 10 May 2022 09:52:30 +0000
Message-ID: <164163.c1122175034@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1122175034
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the right solution for `signal-desktop` would be to double wrap it with a non-binary wrapper, that sets the appropriate flag?

That would be a workaround, though it's slightly complicated to implement right now because `wrapGAppsHook` forces `makeWrapper` to be the binary version. I'm making a cleanup PR in which I'll add explicit `makeShellWrapper` and `makeBinaryWrapper` functions.

Another option would be to somehow support this pattern in binary wrappers, but that seems a bit awkward.
