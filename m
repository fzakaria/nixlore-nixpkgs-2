From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 02:41:49 +0000
Message-ID: <214943.rc1098117271@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1098117271
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh b/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh
> @@ -0,0 +1,53 @@
> [...]
> +  local debug=${DEBUG:-false}
> +  local dryrun=${DRYRUN:-false}
> +  local dryrun_cmd=
> +  if $dryrun; then dryrun_cmd=echo; fi
> +  while read -r file_match_line; do
> +    IFS=, read -r mkspecs_file funcname variable \
> +      default_tool suffix prepare instloc \
> +      < <(sed -E -e 's/\)$//' -e 's/, /,/g' -e 's/[:(]/,/g' <<<"$file_match_line")

Please add a comment or an example, I'm having a hard time understanding these sed commands.
