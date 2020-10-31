From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sat, 31 Oct 2020 19:45:35 +0000
Message-ID: <102251.rc515532235@nixpkgs.nixlore.dev>
In-Reply-To: <102251.patch.83f0bccc89b6@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev> <102251.patch.83f0bccc89b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#discussion_r515532235
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
> @@ -0,0 +1,2 @@
> +#export NIX_SET_BUILD_ID=${SOURCE_DATE_EPOCH:1}
> +export NIX_CFLAGS_COMPILE+=" -frandom-seed=${SOURCE_DATE_EPOCH:1} "

how about 
```suggestion
export NIX_CFLAGS_COMPILE+=" -frandom-seed=$out "
```
