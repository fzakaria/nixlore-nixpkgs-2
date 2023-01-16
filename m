From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Mon, 16 Jan 2023 11:41:43 +0000
Message-ID: <210701.c1383924563@nixpkgs.nixlore.dev>
In-Reply-To: <210701@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#issuecomment-1383924563
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, my bad. Of course I forgot something. In the DokuWiki module, `v = { _file = "/run/abc.txt"; }` will translate to `trim(file_get_contents(${lib.escapeShellArg v._file}))`, especially in Lines 49/50:

https://github.com/NixOS/nixpkgs/blob/befc83905c965adfd33e5cae49acb0351f6e0404/nixos/modules/services/web-apps/dokuwiki.nix#L41-L52

I did not spot the fact that this was missing in this PR. Maybe it's worth adding that here in case some wants to use it for other settings. That way we are guaranteed to have a consistent way of loading something from a file.
