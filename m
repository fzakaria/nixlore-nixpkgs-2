From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urserver: 3.6.0.745 -> 3.9.0.2465
Date: Thu, 04 Mar 2021 01:47:49 +0000
Message-ID: <114727.rc586963740@nixpkgs.nixlore.dev>
In-Reply-To: <114727.rc584908259@nixpkgs.nixlore.dev>
References: <114727@nixpkgs.nixlore.dev> <114727.rc584908259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114727#discussion_r586963740
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/urserver/default.nix b/pkgs/servers/urserver/default.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "urserver";
> -  version = "3.6.0.745";
> +  version = "3.9.0.2465";
>  
>    src = fetchurl {
> -    url = "https://www.unifiedremote.com/static/builds/server/linux-x64/745/urserver-${version}.tar.gz";
> -    sha256 = "1ib9317bg9n4knwnlbrn1wfkyrjalj8js3a6h7zlcl8h8xc0szc8";
> +    url = "https://www.unifiedremote.com/static/builds/server/linux-x64/${builtins.elemAt (builtins.splitVersion "${version}") 3}/urserver-${version}.tar.gz";

Don't know if there's a policy, but some statistics from the nixpkgs repo:
```
$ git grep -o builtins.elemAt | wc -l
53
$ git grep -o lib.elemAt | wc -l
36
$ git grep -o builtins.splitVersion | wc -l
11
$ git grep -o lib.splitVersion | wc -l
8
```
Looks like `builtins` is used slightly more often, but it's not very decisive.
