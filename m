From: "bbhoss" <bbhoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.certifi: 2023.05.07 -> 2023.07.22
Date: Wed, 16 Aug 2023 17:19:03 +0000
Message-ID: <249462.c1680995735@nixpkgs.nixlore.dev>
In-Reply-To: <249462@nixpkgs.nixlore.dev>
References: <249462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249462#issuecomment-1680995735
X-GitHub-Login: bbhoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Update certifi, resolving [CVE-2023-37920](https://github.com/advisories/GHSA-xqr8-7jwr-rhp7).
> 
> That shouldn't affect us, since:
> 
> ```
>   postPatch = ''
>     # Use our system-wide ca-bundle instead of the bundled one
>     rm -v "certifi/cacert.pem"
>     ln -snvf "${cacert}/etc/ssl/certs/ca-bundle.crt" "certifi/cacert.pem"
>   '';
> ```
> 
> and #245750

thanks for mentioning that @ajs124. glad it's not a real security issue then. still, my container scanner is detecting this CVE as being present, likely it's just checking the certifi version number. i'm sure I'm not the only one affected so maybe it should still be bumped.
