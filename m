From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: Overhaul for structured settings
Date: Thu, 05 Jan 2023 21:42:50 +0000
Message-ID: <208299.c1372813568@nixpkgs.nixlore.dev>
In-Reply-To: <208299@nixpkgs.nixlore.dev>
References: <208299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208299#issuecomment-1372813568
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I would split it split it something like this:

- [x] Introduce structured `settings`, `pluginsConfig` and `aclOptions`[^1] with the appropriate deprecation warnings. Adding only the plain "see if introduced settings attr works" (Testing `._file` helpers work for example)
- [x] #209246: Package modification helpers with `postInstall` (2d835500c09) and the `combine` (999be0ac7de) function.
- [x] #209253: Add `phpPackage` and `phpOptions` (63695fde9eb).
- [x] #209316: General housekeeping like simplifying the Plugin and template examples, deduplicating the tests for caddy and nginx, adding rewrite tests and small things that won't fit into the previous ones.

Does this sound like a good approach in terms of better reviewwability? I should have time to do the splitting this weekend.

[^1]: From the gut I'd keep `aclOptions` in this PR since I think this goes in the same direction of trying to specify anything configurable as as specific as we can do. But this is not a strong opinion, so I'd be happy to hear your rational on that one and building this into another PR as well.
