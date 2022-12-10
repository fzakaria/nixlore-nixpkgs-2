From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.27.3 -> 2.0.2
Date: Sat, 10 Dec 2022 16:17:27 +0000
Message-ID: <204909.rc1045104339@nixpkgs.nixlore.dev>
In-Reply-To: <204909.patch.2d919c1060f2@nixpkgs.nixlore.dev>
References: <204909@nixpkgs.nixlore.dev> <204909.patch.2d919c1060f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204909#discussion_r1045104339
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dasel/default.nix b/pkgs/applications/misc/dasel/default.nix
> @@ -5,30 +5,33 @@
> [...]
>    doInstallCheck = true;
>    installCheckPhase = ''
> -    if [[ "$("$out/bin/${pname}" --version)" == "${pname} version ${version}" ]]; then
> -      echo "" | $out/bin/dasel put object -p yaml -t string -t int "my.favourites" colour=red number=3 | grep -q red
> -      echo '${pname} smoke check passed'
> +    runHook preInstallCheck
> +    if [[ $($out/bin/dasel --version) == "dasel version ${version}" ]]; then
> +      $out/bin/dasel --help

This isn't checked, we can remove it.
```diff
-      $out/bin/dasel --help
```
