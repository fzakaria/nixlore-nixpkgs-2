From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Tue, 07 Feb 2023 07:44:00 +0000
Message-ID: <214943.rc1098283078@nixpkgs.nixlore.dev>
In-Reply-To: <214943.rc1098116090@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev> <214943.rc1098116090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#discussion_r1098283078
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh b/pkgs/development/libraries/qt-6/functions/broken-mkspecs-files-disable.sh
> @@ -0,0 +1,53 @@
> [...]
> +  local instloc_expected=$3 # $dev/bin or $dev/libexec
> +  local funcname_expected=$4 # qtPrepareTool or qtPrepareLibExecTool
> +  local mkspecs_path=mkspecs/features
> +  local mkspecs_file_pattern='*.prf'
> +  local debug=${DEBUG:-false}
> +  local dryrun=${DRYRUN:-false}
> +  local dryrun_cmd=
> +  if $dryrun; then dryrun_cmd=echo; fi

dryrun is useful for debugging and unit-testing

so i can run this function on a read-only nix store
