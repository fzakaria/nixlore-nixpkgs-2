From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Fri, 13 Oct 2023 15:32:12 +0000
Message-ID: <260887.rc1358419530@nixpkgs.nixlore.dev>
In-Reply-To: <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.patch.febe2cc288fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1358419530
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -25,14 +26,14 @@
> [...]
>    pname = "gnucash";
>    version = "5.4";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      # Upstream uploaded a -1 tarball on the same release, remove on next release
> -    url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}-1.tar.bz2";
> +    url = "https://github.com/Gnucash/gnucash/releases/download/${oldAttrs.version}/${oldAttrs.pname}-${oldAttrs.version}-1.tar.bz2";

```suggestion
    url = "https://github.com/Gnucash/gnucash/releases/download/${oldAttrs.version}/gnucash-${oldAttrs.version}-1.tar.bz2";
```
