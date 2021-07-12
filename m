From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-vm-tools: 11.2.5 -> 11.3.0
Date: Mon, 12 Jul 2021 01:20:39 +0000
Message-ID: <129978.rc667568907@nixpkgs.nixlore.dev>
In-Reply-To: <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
References: <129978@nixpkgs.nixlore.dev> <129978.patch.c619e1187952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129978#discussion_r667568907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -54,24 +38,25 @@ stdenv.mkDerivation rec {
>       sed -i 's,/sbin/shutdown,shutdown,' lib/system/systemLinux.c
>    '';
>  
> -  configureFlags = [ "--without-kernel-modules" "--without-xmlsecurity" ]
> +  configureFlags = [ "--without-kernel-modules" "--without-xmlsecurity" "--with-udev-rules-dir=${placeholder "out"}/lib/udev/rules.d" ]
>      ++ lib.optional (!withX) "--without-x";

```suggestion
  configureFlags = [
    "--without-kernel-modules"
    "--without-xmlsecurity"
    "--with-udev-rules-dir=${placeholder "out"}/lib/udev/rules.d"
  ] ++ lib.optional (!withX) "--without-x";
```
