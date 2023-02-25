From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 11:31:54 +0000
Message-ID: <218182.c1445060871@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#issuecomment-1445060871
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I said you should roll this back to what you had before, because it built before :sweat_smile:. One of the many variables you added prolly breaks stuff.

I think using `$out` in Nix-level expressions might not expand properly when they find their way into bash code (to `$o` instead), which gives you those bad `ut/lib` paths.

Edit: If you *need* to refer to `out` like that, you should use `${placeholder "out"}` which expands the `out` via Nix. But there shouldn't be a reason to do so here.
