From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: improve arch/ABI compatibility, fix packages that use stdenvNoCC
Date: Wed, 22 Sep 2021 19:32:39 +0000
Message-ID: <137886.rc714248986@nixpkgs.nixlore.dev>
In-Reply-To: <137886.patch.a7f5e8321e9d@nixpkgs.nixlore.dev>
References: <137886@nixpkgs.nixlore.dev> <137886.patch.a7f5e8321e9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137886#discussion_r714248986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -143,7 +143,8 @@ with pkgs;
>  
>    autorestic = callPackage ../tools/backup/autorestic { };
>  
> -  autoPatchelfHook = makeSetupHook { name = "auto-patchelf-hook"; }
> +  autoPatchelfHook = makeSetupHook
> +    { name = "auto-patchelf-hook"; deps = [ bintools ]; }

```suggestion
  autoPatchelfHook = makeSetupHook { name = "auto-patchelf-hook"; deps = [ bintools ]; }
```
