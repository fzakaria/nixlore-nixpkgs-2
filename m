From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lshw: B.02.18 -> 02.19
Date: Thu, 21 Apr 2022 13:11:08 +0000
Message-ID: <169577.rc855168886@nixpkgs.nixlore.dev>
In-Reply-To: <169577.patch.5b17034ddcc2@nixpkgs.nixlore.dev>
References: <169577@nixpkgs.nixlore.dev> <169577.patch.5b17034ddcc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169577#discussion_r855168886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lshw/default.nix b/pkgs/tools/system/lshw/default.nix
> @@ -1,40 +1,40 @@
> [...]
> -    sed -e "s/return \"unknown\"/return \"${version}\"/" \
> -        -i src/core/version.cc
> -  '';
> -
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +    "VERSION=${actualVersion}"

```suggestion
    "VERSION=${src.rev}"
```
