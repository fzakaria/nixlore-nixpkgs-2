From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-rbw: add previously implicit dependency to rbw
Date: Sat, 29 Apr 2023 10:10:21 +0000
Message-ID: <228877.rc1181035687@nixpkgs.nixlore.dev>
In-Reply-To: <228877.patch.75ed5ecfd655@nixpkgs.nixlore.dev>
References: <228877@nixpkgs.nixlore.dev> <228877.patch.75ed5ecfd655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228877#discussion_r1181035687
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-rbw/default.nix b/pkgs/applications/misc/rofi-rbw/default.nix
> @@ -21,6 +21,10 @@ buildPythonApplication rec {
>  
>    pythonImportsCheck = [ "rofi_rbw" ];
>  
> +  preFixup = ''
> +    makeWrapperArs+=(--prefix PATH : ${lib.makeBinPath [ rbw ]})

```suggestion
    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ rbw ]})
```
