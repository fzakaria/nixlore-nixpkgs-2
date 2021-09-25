From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: fix build on bash-5
Date: Sat, 25 Sep 2021 10:22:08 +0000
Message-ID: <139392.rc716022873@nixpkgs.nixlore.dev>
In-Reply-To: <139392.patch.153b9c127540@nixpkgs.nixlore.dev>
References: <139392@nixpkgs.nixlore.dev> <139392.patch.153b9c127540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139392#discussion_r716022873
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mop/default.nix b/pkgs/applications/misc/mop/default.nix
> @@ -10,6 +10,10 @@ buildGoPackage rec {
>  
>    preConfigure = ''
>      for i in $(find . -type f);do

rather than using a subshell and a find, how about a glob, it would be more precise
```
for i in **/*.go ;do
...
done
```
you wouldn't need the case expression
