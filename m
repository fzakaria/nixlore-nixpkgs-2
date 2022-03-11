From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] make-darwin-bundle: Use actual bin output
Date: Fri, 11 Mar 2022 19:07:54 +0000
Message-ID: <163558.rc824998095@nixpkgs.nixlore.dev>
In-Reply-To: <163558.rc824938025@nixpkgs.nixlore.dev>
References: <163558@nixpkgs.nixlore.dev> <163558.rc824938025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163558#discussion_r824998095
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,16 +150,16 @@ convertDesktopFile() {
>      local -r file=$1
>      local -r sharePath=$(dirname "$(dirname "$file")")
>      local -r name=$(getDesktopParam "${file}" "^Name")
> -    local -r exec=$(getDesktopParam "${file}" "Exec")
> +    local -r exec=$(getDesktopParam "${file}" "Exec" | sed -e 's/ %[fFuU]$//')

echo : )

something like

```
    ${if customExec != null then ''
      local -r exec=${lib.escapeShellArg customExec}
    '' else ''
      local -r execRaw=$(getDesktopParam "${file}" "Exec")
      local -r exec=$(echo "$execRaw" | sed -e 's/ %[fFuU]$//')
      [[ "$exec" != "$execRaw" ]] && echo "makeDarwinBundle: patching exec from '$execRaw' to '$exec'. maybe override with customExec"
    ''}
```
