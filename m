From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 29 Jan 2021 17:37:06 +0000
Message-ID: <109094.rc566984069@nixpkgs.nixlore.dev>
In-Reply-To: <109094.rc563803836@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.rc563803836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r566984069
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -18,74 +18,18 @@ version=$(cd $kernel/lib/modules && ls -d *)
> [...]
> -            || echo "WARNING: missing firmware $i for module $module"
> -    done
> +
> +export allowMissing firmware
> +copy-closure "$kernel" "$out"
> +
> +find "$out/lib/modules" -type f -print0 | while read -d $'\0'; do
> +    nuke-refs "$target"

I mistakenly thought nuke-refs was part of stdenv (instead of an external package).. put it back in the original place.
