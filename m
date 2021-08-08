From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-simple-deploy: 0.1.1 -> 0.2.1
Date: Sun, 08 Aug 2021 09:55:57 +0000
Message-ID: <133104.rc684747908@nixpkgs.nixlore.dev>
In-Reply-To: <133104.patch.b62530ba3205@nixpkgs.nixlore.dev>
References: <133104@nixpkgs.nixlore.dev> <133104.patch.b62530ba3205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133104#discussion_r684747908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-simple-deploy/default.nix b/pkgs/tools/package-management/nix-simple-deploy/default.nix
> @@ -1,21 +1,29 @@
> [...]
> +    wrapProgram "$out/bin/nix-simple-deploy" \
> +      --prefix PATH : "${lib.makeBinPath [ openssh nix-serve ]}"
> +  '';
>  
>    meta = with lib; {
>      description = "Deploy software or an entire NixOS system configuration to another NixOS system";
>      homepage = "https://github.com/misuzu/nix-simple-deploy";
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
