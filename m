From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Tue, 11 Aug 2020 01:01:48 +0000
Message-ID: <92081.rc468267228@nixpkgs.nixlore.dev>
In-Reply-To: <92081.patch.b155b1dafb52@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev> <92081.patch.b155b1dafb52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#discussion_r468267228
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -19,36 +19,55 @@ version=$(cd $kernel/lib/modules && ls -d *)
>  echo "kernel version is $version"
>  
>  # Determine the dependencies of each root module.
> -closure=
> +mkdir -p $out/lib/modules/"$version"
> +touch closure

Using an array could be nicer here, since it avoids word-splitting "fun":

```
closure=()
[…]
closure+=("$module")
[…]
for module in "${closure[@]}"; do […]
```
