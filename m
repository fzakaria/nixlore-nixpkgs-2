From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Fri, 15 Jul 2022 14:28:50 +0000
Message-ID: <181180.rc922222773@nixpkgs.nixlore.dev>
In-Reply-To: <181180.patch.18c07ad1507b@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev> <181180.patch.18c07ad1507b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#discussion_r922222773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -176,6 +177,7 @@ self = stdenv.mkDerivation {
>    installFlags = [ "sysconfdir=$(out)/etc" ];
>  
>    doInstallCheck = true;
> +  installCheckTarget = if atLeast210 then "installcheck" else null;

```suggestion
  installCheckTarget = lib.optionalString atLeast210 "installcheck";
```
nit
