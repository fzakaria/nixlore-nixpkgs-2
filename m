From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] games: /s/name/pname&version/
Date: Wed, 23 Jun 2021 11:01:26 +0000
Message-ID: <127823.rc656986951@nixpkgs.nixlore.dev>
In-Reply-To: <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
References: <127823@nixpkgs.nixlore.dev> <127823.patch.ce3b463c7900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127823#discussion_r656986951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rogue/default.nix b/pkgs/games/rogue/default.nix
> @@ -1,11 +1,12 @@
> [...]
> +  version = "5.4.4";
>  
>    src = fetchurl {
>      urls = [
> -      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue5.4.4-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue5.4.4-src.tar.gz"
> +      "https://src.fedoraproject.org/repo/pkgs/rogue/rogue5.4.4-src.tar.gz/033288f46444b06814c81ea69d96e075/rogue${version}-src.tar.gz"
>        "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue5.4.4-src.tar.gz"
>        "http://rogue.rogueforge.net/files/rogue5.4/rogue5.4.4-src.tar.gz"

```suggestion
      "http://ftp.vim.org/ftp/pub/ftp/os/Linux/distr/slitaz/sources/packages-cooking/r/rogue${version}-src.tar.gz"
      "http://rogue.rogueforge.net/files/rogue${lib.versions.majorMinor version}/rogue${version}-src.tar.gz"
```
