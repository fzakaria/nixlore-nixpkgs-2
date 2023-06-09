From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_raysession:_Fix_issues_with_qt_not_being_patche?= =?utf-8?q?d_(can=E2=80=99t_find_platform,_qt_version_mismatch_error_etc)?=
Date: Fri, 09 Jun 2023 03:34:10 +0000
Message-ID: <236762.rc1223802289@nixpkgs.nixlore.dev>
In-Reply-To: <236762.patch.454f6385eeba@nixpkgs.nixlore.dev>
References: <236762@nixpkgs.nixlore.dev> <236762.patch.454f6385eeba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236762#discussion_r1223802289
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
> @@ -35,7 +36,10 @@ buildPythonApplication rec {
>    ];
>  
>    postFixup = ''
> -    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
> +    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath" "$out/bin"

```suggestion
    wrapPythonProgramsIn "$out/share/raysession/src" "$out $pythonPath"
```
It seems that this parameter is unnecessary. 
https://github.com/NixOS/nixpkgs/blob/58e6faecd51ea396019419764eaf43ba993a8ba7/pkgs/development/interpreters/python/wrap.sh#L42-L45
