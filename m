From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 15:18:31 +0000
Message-ID: <109094.rc563803836@nixpkgs.nixlore.dev>
In-Reply-To: <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r563803836
X-GitHub-Login: Profpatsch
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

why is it correct to draw out `nuke-refs`? It was fairly deeply nested before. It should be easier to verify correctness if the first commit is a 1:1 translation and refactors like this are split into further commits.
