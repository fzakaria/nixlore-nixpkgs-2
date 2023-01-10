From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 10 Jan 2023 01:36:39 +0000
Message-ID: <209870.c1376601523@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1376601523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for such a detailed writeup in that blog post. I will read it (and a couple of your other comments I haven't yet replied to) in the morning

Nice writeup!  Most of the material in there is aimed at people who don't know Nix or nixpkgs yet.  It reminds me a lot of the guy who [live-blogged](https://ianthehenry.com/posts/how-to-learn-nix/) the process of him learning Nix.

> Thus the hack:
> --- a/pkgs/build-support/cc-wrapper/default.nix
> +++ b/pkgs/build-support/cc-wrapper/default.nix

Could you submit [this](https://trofi.github.io/posts/275-nixpkgs-bootstrap-deep-dive.html#cb32) as a standalone PR?  My `revert-mallinfo2.patch` hack doesn't fix the problem on x86_64, but I think your solution does (currently checking).

> Still unfixed lower hanging fruits are:
> - Ideally I would like to delete libgcc_s.so.1 out of glibc’s lib/ directory entirely and it will solve this problem completely.
> - static build of gcc dependencies also looks like a workaround of bootstrapTools placing everything into one directory

That's what this PR does! :)
