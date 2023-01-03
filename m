From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvs2svn: drop
Date: Tue, 03 Jan 2023 15:21:35 +0000
Message-ID: <208782.rc1060687700@nixpkgs.nixlore.dev>
In-Reply-To: <208782.patch.0a8da33a3164@nixpkgs.nixlore.dev>
References: <208782@nixpkgs.nixlore.dev> <208782.patch.0a8da33a3164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208782#discussion_r1060687700
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -318,6 +318,7 @@ mapAliases ({
>    curaByDagoma = throw "curaByDagoma has been removed from nixpkgs, because it was unmaintained and dependent on python2 packages"; # Added 2022-01-12
>    curaLulzbot = throw "curaLulzbot has been removed due to insufficient upstream support for a modern dependency chain"; # Added 2021-10-23
>    cv = throw "'cv' has been renamed to/replaced by 'progress'"; # Converted to throw 2022-02-22
> +  cvs2svn = throw "'cvs2svn' has been removed because it only supports pypy2"; # Added 2023-01-02

Actually the code supports `python2`. Our derivation used `pypy2` either for performance or to avoid the deprecation of `python2`, however it will not work regardless.

```suggestion
  cvs2svn = throw "'cvs2svn' has been removed because it only supports python2"; # Added 2023-01-02
```
