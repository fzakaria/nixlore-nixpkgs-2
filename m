From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 22:53:47 +0000
Message-ID: <211615.rc1083115967@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082841151@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082841151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083115967
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,56 @@
> [...]
> +, fetchFromGitHub
> +, autoreconfHook
> +, cups
> +, libcupsfilters
> +, ghostscript
> +, pkg-config
> +, poppler_utils
> +, mupdf # mutool

mutool is part of mupdf and picked up by `./configure` - this will be clear in a commit I'm going to push in a moment, where I'll specify the tool paths explicitly which seems to be the better approach (cups-filters did this as well)
