From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 11:26:25 +0000
Message-ID: <205954.rc1188517524@nixpkgs.nixlore.dev>
In-Reply-To: <205954.patch.11b967964222@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.patch.11b967964222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1188517524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -38,8 +30,85 @@ stdenv.mkDerivation rec {
> [...]
> +      runHook postInstall
> +    '';
> +
> +    dontConfigure = true;
> +    dontBuild = true;
> +
> +    # NB! This did the trick, otherwise it segfaults! However I don't understand why!
> +    dontStrip = true;

```suggestion
    dontStrip = true;

    inherit meta;
```
