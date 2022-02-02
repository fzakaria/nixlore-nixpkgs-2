From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nsxiv: init at 27.1
Date: Wed, 02 Feb 2022 22:23:51 +0000
Message-ID: <141497.rc798063183@nixpkgs.nixlore.dev>
In-Reply-To: <141497.patch.30377b60b537@nixpkgs.nixlore.dev>
References: <141497@nixpkgs.nixlore.dev> <141497.patch.30377b60b537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141497#discussion_r798063183
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -853,6 +853,7 @@ mapAliases ({
>    solr_8 = solr; # added 2021-01-30
>    spectral = neochat; # added 2020-12-27
>    sundials_3 = throw "sundials_3 was removed in 2020-02. outdated and no longer needed";
> +  sxiv = nsxiv; # added 2021-10-17

I disagree with this change, you can't replace `sxiv` with `nsxiv` transparently if the new package doesn't provide the same binary name.

People will install `sxiv`, the installation process will work but user won't find `sxiv`, this is very confusing for users.
