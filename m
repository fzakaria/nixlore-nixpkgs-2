From: "YHNdnzj" <YHNdnzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Wed, 27 Sep 2023 15:05:32 +0000
Message-ID: <252766.c1737588263@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1737588263
X-GitHub-Login: YHNdnzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, so you still disagree on the "if you get EPERM, show a generic error message suggesting --runtime" that @bluca suggested, right?

Yes. I'd love to introduce `--runtime` for `networkctl edit` and `machinectl edit`, though. And if I got more spare time I'd work on it.

> A generic "tried to write but filesystem read-only, try again with --runtime" would make sense to me, as it's not nix-specific

The precedence issue is what I find really annoying. `systemctl edit` would error out in that case, but users placing units manually and expecting it to work could very likely get unexpected results. Placing everything in `/etc/` is fundamentally wrong IMHO.
