From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchance: Fix issues with qt not being patched
Date: Fri, 09 Jun 2023 03:38:53 +0000
Message-ID: <236767.rc1223804810@nixpkgs.nixlore.dev>
In-Reply-To: <236767.patch.07f70f87f46a@nixpkgs.nixlore.dev>
References: <236767@nixpkgs.nixlore.dev> <236767.patch.07f70f87f46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236767#discussion_r1223804810
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/patchance/default.nix b/pkgs/applications/audio/patchance/default.nix
> @@ -28,7 +29,10 @@ buildPythonApplication rec {
>    ];
>  
>    postFixup = ''
> -    wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath"
> +    wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath" "$out/bin"

```suggestion
    wrapPythonProgramsIn "$out/share/patchance/src" "$out $pythonPath"
```
It seems that this parameter is unnecessary. 
https://github.com/NixOS/nixpkgs/blob/58e6faecd51ea396019419764eaf43ba993a8ba7/pkgs/development/interpreters/python/wrap.sh#L42-L45
