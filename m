From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Fri, 28 Oct 2022 09:25:28 +0000
Message-ID: <191724.c1294756564@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1294756564
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I suppose it will be better to revert until we have a better version of this deduplication.

Any preliminary comments on this approach?
```bash
ccWrapper_addCVars () {
    # See ../setup-hooks/role.bash
    local role_post
    getHostRoleEnvHook
    # Avoid adding non-existent directories and duplicates.

    local CFLAGS_varname="NIX_CFLAGS_COMPILE${role_post}"
    if [ -d "$1/include" ] \
            && (! printf %s " ${!CFLAGS_varname} " | grep -q -F " $1/include " ); then
        export ${CFLAGS_varname}+=" -isystem $1/include"
    fi

    if [ -d "$1/Library/Frameworks" ] \
            && (! printf %s " ${!CFLAGS_varname} " | grep -q -F " $1/Library/Frameworks " ); then
        export ${CFLAGS_varname}+=" -iframework $1/Library/Frameworks"
    fi
}
```
- I quickly tried `<<<` but it caused some issues even on linux.  I didn't look deeply what was wrong there, as printf sounds nice.
- I fixed the missing `$role_post` suffix, but I couldn't avoid some complication of the code.
- I moved this new condition into the `if`, because it seemed cleaner.
- I checked that the original problem with darwin is gone (on `x86_64-darwin`).
