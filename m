From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 20 Jan 2023 22:09:06 +0000
Message-ID: <211615.rc1083091310@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082834228@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082834228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083091310
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +  buildInputs = [
> +    cups
> +    ghostscript
> +    poppler_utils
> +    mupdf.bin

I'm reasonably confident these belong in `buildInputs`: 

- The relevant code in `libppd`/`libcupsfilters` was adapted from `cups-filters` (`pkgs/misc/cups/filters.nix`) which also has mupdf etc. in `buildInputs`
- As far as I can tell `libppd`/`libcupsfilters` only use these tools at runtime

Apart from that, I could probably change `mupdf.bin` back to `mupdf` - apparently `bin` is the default output (?) for `mupdf`
