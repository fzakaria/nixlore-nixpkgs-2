From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sorted-grep: init at 1.0
Date: Fri, 21 Oct 2022 01:26:17 +0000
Message-ID: <196866.rc1001266941@nixpkgs.nixlore.dev>
In-Reply-To: <196866.rc1000185669@nixpkgs.nixlore.dev>
References: <196866@nixpkgs.nixlore.dev> <196866.rc1000185669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196866#discussion_r1001266941
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sorted-grep/default.nix b/pkgs/tools/text/sorted-grep/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    description = "Sgrep (sorted grep) searches sorted input files for lines that match a search key";
> +    longDescription = ''
> +      Sgrep (sorted grep) searches sorted input files for lines that match a search
> +      key and outputs the matching lines. When searching large files sgrep is much
> +      faster than traditional Unix grep, but with significant restrictions.
> +    '';
> +    platforms = platforms.unix;
> +    license = licenses.gpl3;

I thought it would be `gpl3` without an explicit "or later version" license application but then I reviewed COPYING and saw

> If the Program does not specify a version number of the GNU General Public License, you may choose any version ever published by the Free Software Foundation.

and in combination with the only "license application" clause found in sgrep.c:

```
 * Copyright 2009 Stephen C. Losen.  Distributed under the terms
 * of the GNU General Public License (GPL)
```

I think you are right and I'll go change it to `gpl3Plus`.
