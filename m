From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Mon, 25 Jan 2021 15:17:00 +0000
Message-ID: <109094.rc563802525@nixpkgs.nixlore.dev>
In-Reply-To: <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev> <109094.patch.d7f2fb4cff01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#discussion_r563802525
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -18,74 +18,18 @@ version=$(cd $kernel/lib/modules && ls -d *)
> [...]
> -        mkdir -p "$out/lib/firmware/$(dirname "$i")"
> -        echo "firmware for $module: $i"
> -        cp "$firmware/lib/firmware/$i" "$out/lib/firmware/$i" 2>/dev/null \
> -            || echo "WARNING: missing firmware $i for module $module"
> -    done
> +
> +export allowMissing firmware
> +copy-closure "$kernel" "$out"

I feel like there should be a bit more documentation of what copy-closure does, currently there is only the executable and the code
