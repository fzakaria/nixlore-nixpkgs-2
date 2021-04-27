From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: hard code wine path
Date: Tue, 27 Apr 2021 19:24:34 +0000
Message-ID: <120627.rc621527696@nixpkgs.nixlore.dev>
In-Reply-To: <120627.patch.9cbe07c1b244@nixpkgs.nixlore.dev>
References: <120627@nixpkgs.nixlore.dev> <120627.patch.9cbe07c1b244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120627#discussion_r621527696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridgectl/default.nix b/pkgs/tools/audio/yabridgectl/default.nix
> @@ -17,6 +22,13 @@ rustPlatform.buildRustPackage rec {
>  
>    patchFlags = [ "-p3" ];
>  
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/yabridgectl" \
> +      --prefix PATH : "${wine}/bin"

```suggestion
      --prefix PATH : ${lib.makeBinPath [ wine ]}
```
