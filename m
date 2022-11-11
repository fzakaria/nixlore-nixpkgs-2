From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Fri, 11 Nov 2022 08:04:01 +0000
Message-ID: <148906.rc1019970770@nixpkgs.nixlore.dev>
In-Reply-To: <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r1019970770
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -419,7 +419,7 @@ if [ "$action" = edit ]; then
>      exit 1
>  fi
>  
> -SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60"
> +SSHOPTS=("${SSHOPTS[@]}" '-o' 'ControlMaster=auto' '-o' "ControlPath=${tmpDir}/ssh-%n" '-o' 'ControlPersist=60')

This still removes the ability for the user to set `NIX_SSHOPTS`.

One solution that doesn’t anger ShellCheck is
```bash
read -ra SSHOPTS <<<"$NIX_SSHOPTS"
SSHOPTS+=(-o ControlMaster=auto -o "ControlPath=$tmpDir/ssh-%n" -o ControlPersist=60)
```
This is still not ideal: it does not provide a way for the user to pass an option containing a space. (You might hope for something like `NIX_SSHOPTS='-o foo="bar baz"'` or `NIX_SSHOPTS='-o foo=bar\ baz'` to work, but it does not.) But at least that’s not a regression from the existing script. Bash doesn’t seem to have a builtin way to split a string respecting quotes without using `eval`.
