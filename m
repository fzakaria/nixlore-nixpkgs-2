From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Sat, 21 Jan 2023 00:02:20 +0000
Message-ID: <211615.rc1083147405@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1082842704@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1082842704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1083147405
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,56 @@
> [...]
> +  # Fix missing includes on darwin
> +  prePatch = lib.strings.optionalString (stdenv.hostPlatform.libc != "glibc")
> +    ''
> +      substituteInPlace ppd/ppd-collection.cxx \
> +        --replace \
> +        '#include <sys/wait.h>' \
> +        "#include <sys/wait.h>''\n#include <signal.h>''\n#include <libgen.h>''\nextern char **environ;"
> +    '';

No, haven't asked yet, but all of my fixes should be upstreamable (just a question of time)
