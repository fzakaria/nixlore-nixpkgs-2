From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Mon, 17 Aug 2020 07:12:15 +0000
Message-ID: <92081.rc471284173@nixpkgs.nixlore.dev>
In-Reply-To: <92081.rc468267228@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev> <92081.rc468267228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#discussion_r471284173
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

Aah, I see. Yeah, you can work around that by making what's piped into `while` run in the subshell instead, as in…
```
while read cmd module args ; do
  […]
done < <(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module")
```
but that does make reading it a little more confusing. Alternatively:
```
exec 5< <(modprobe --config no-config -d $kernel --set-version "$version" --show-depends "$module")
while read -u 5 cmd module args ; do
  […]
done
```
but yeah I'd say leave it as is now :)
