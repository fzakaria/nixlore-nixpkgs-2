From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Fri, 02 May 2025 16:01:05 +0000
Message-ID: <240420.rc2071828636@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2071828636
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/old-engine.nix b/pkgs/tools/system/uefitool/old-engine.nix
> @@ -43,15 +33,16 @@ mkDerivation rec {
> [...]
> -    cp ${lib.concatStringsSep " " installFiles} "$out"/bin
> +    cp UEFITool UEFIReplace/UEFIReplace UEFIPatch/UEFIPatch "$out"/bin
>    '';
>  
>    meta = with lib; {
>      description = "UEFI firmware image viewer and editor";
>      homepage = "https://github.com/LongSoft/uefitool";
>      license = licenses.bsd2;

```suggestion
  meta = {
    description = "UEFI firmware image viewer and editor";
    homepage = "https://github.com/LongSoft/uefitool";
    license = lib.licenses.bsd2;
```
