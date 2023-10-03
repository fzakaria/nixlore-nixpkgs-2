From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.173.4 -> 3.173.20, stop using nixpkgs electron
Date: Tue, 03 Oct 2023 13:28:05 +0000
Message-ID: <247061.rc1344108382@nixpkgs.nixlore.dev>
In-Reply-To: <247061.patch.74710589f146@nixpkgs.nixlore.dev>
References: <247061@nixpkgs.nixlore.dev> <247061.patch.74710589f146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247061#discussion_r1344108382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -1,45 +1,38 @@
> [...]
>  
> -  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";
> +  nativeBuildInputs = [ autoPatchelfHook desktop-file-utils ];
>  
> -  installPhase = ''
> -    runHook preInstall
> +in appimageTools.wrapType2 rec {
> +  inherit name src;

```suggestion
  inherit pname src;
```
