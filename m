From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle builtin modules better
Date: Mon, 17 Aug 2020 06:15:04 +0000
Message-ID: <92081.rc471251933@nixpkgs.nixlore.dev>
In-Reply-To: <92081.rc468267228@nixpkgs.nixlore.dev>
References: <92081@nixpkgs.nixlore.dev> <92081.rc468267228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92081#discussion_r471251933
X-GitHub-Login: CrystalGamma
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

The reason I used a file here was because the `while read` loop seems to run in a subshell, so code afterwards can't use any variables that are set in the loop. I personally don't have experience with arrays in Bourne-based shells (I use fish where I can) but I would assume the same holds for them. Anyway, thanks for merging. :)
