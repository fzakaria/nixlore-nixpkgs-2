From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Wed, 07 Jun 2023 13:47:14 +0000
Message-ID: <236382.rc1221633244@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.60b9879dfed5@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.60b9879dfed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1221633244
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -46,10 +46,23 @@
> [...]
> -    grep "One warning printed" "$out"
> -  '';
> +  } (
> +    # the behaviour of chktex has been changed in texlive-2023.
> +    # the return code now indicates whether warnings/errors have been emmited.
> +    # chktex is supposed to return 2 when it (successfully) finds warnings, but no errors,
> +    # see http://git.savannah.nongnu.org/cgit/chktex.git/commit/?id=ec0fb9b58f02a62ff0bfec98b997208e9d7a5998
> +    if texlive.bin.core.version >= "2023"

```suggestion
    if (lib.versionAtLeast "2023" texlive.bin.core.version)
```
