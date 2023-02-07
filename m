From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 02:44:44 +0000
Message-ID: <214943.rc1098118475@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1098118475
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-restore.sh b/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-restore.sh
> @@ -0,0 +1,65 @@
> [...]
> +  local dryrun=${DRYRUN:-false}
> +  local dryrun_cmd=
> +  if $dryrun; then dryrun_cmd=echo; fi
> +  while read -r file_match_line; do
> +    # note: mkspecs_file_bak != mkspecs_file
> +    IFS=, read -r mkspecs_file_bak funcname variable \
> +      default_tool suffix prepare instloc \
> +      < <(sed -E -e 's/\)$//' -e 's/, /,/g' -e 's/[:(]/,/g' <<<"$file_match_line")

Is it possible to de-duplicate some of these logic? We can keep them in the same .sh file. (Ideally it should be under the hooks directory, why functions)
