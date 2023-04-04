From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip.sh: preserve file dates
Date: Tue, 04 Apr 2023 17:51:19 +0000
Message-ID: <224669.rc1157584013@nixpkgs.nixlore.dev>
In-Reply-To: <224669.rc1157473498@nixpkgs.nixlore.dev>
References: <224669@nixpkgs.nixlore.dev> <224669.rc1157473498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224669#discussion_r1157584013
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -39,8 +39,8 @@ _doStrip() {
>          if [[ "${dontStrip-}" || "${flag-}" ]] || ! type -f "${stripCmd-}" 2>/dev/null 1>&2
>          then continue; fi
>  
> -        stripDirs "$stripCmd" "$ranlibCmd" "$debugDirList" "${stripDebugFlags[*]:--S}"
> -        stripDirs "$stripCmd" "$ranlibCmd" "$allDirList" "${stripAllFlags[*]:--s}"
> +        stripDirs "$stripCmd" "$ranlibCmd" "$debugDirList" "${stripDebugFlags[*]:--S --p}"
> +        stripDirs "$stripCmd" "$ranlibCmd" "$allDirList" "${stripAllFlags[*]:--s --p}"

Nope, should have been `-p` indeed! (in fact `--p` does work, but let's not rely on that)
