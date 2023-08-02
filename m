From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 02 Aug 2023 22:06:50 +0000
Message-ID: <201562.rc1282462588@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1282462588
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/Use-locale.h-instead-of-removed-xlocale.h-header.patch b/pkgs/tools/system/osquery/Use-locale.h-instead-of-removed-xlocale.h-header.patch
> @@ -0,0 +1,29 @@
> [...]
> +Signed-off-by: Jack Baldry <jack.baldry@grafana.com>
> +---
> + libraries/cmake/source/augeas/gnulib/generated/linux/x86_64/lib/locale.h  | 4 ++--
> + 1 file changed, 2 insertions(+), 2 deletions(-)
> +
> +diff --git a/libraries/cmake/source/augeas/gnulib/generated/linux/x86_64/lib/locale.h b/libraries/cmake/source/augeas/gnulib/generated/linux/x86_64/lib/locale.h
> +--- a/libraries/cmake/source/augeas/gnulib/generated/linux/x86_64/lib/locale.h
> ++++ b/libraries/cmake/source/augeas/gnulib/generated/linux/x86_64/lib/locale.h

@vcunat The issue likely stems from this patch being specific for x86_64. The issue exists in x86_64 as well, but the patch resolves it. So maybe a new PR with a fix for remaining platforms would have it build in a more satisfying manner in the future.
