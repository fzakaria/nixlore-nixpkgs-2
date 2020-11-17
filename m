From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Treewide: change all occurrences of "name" to "pname-version"
Date: Tue, 17 Nov 2020 12:18:12 +0000
Message-ID: <104045.rc525110717@nixpkgs.nixlore.dev>
In-Reply-To: <104045@nixpkgs.nixlore.dev>
References: <104045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104045#discussion_r525110717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mp3gain/default.nix b/pkgs/applications/audio/mp3gain/default.nix
> @@ -1,9 +1,11 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "mp3gain-1.6.2";
> +  pname = "mp3gain";
> +  version = "1.6.2";
> +
>    src = fetchurl {
> -    url = "mirror://sourceforge/mp3gain/mp3gain-1_6_2-src.zip";
> +    url = "mirror://sourceforge/mp3gain/${pname}-1_6_2-src.zip";

```suggestion
    url = "mirror://sourceforge/mp3gain/${pname}-${builtins.replaceStrings ["."] ["_"] version}-src.zip";
```

I did not test this.
