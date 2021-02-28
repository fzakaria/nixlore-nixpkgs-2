From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sub-batch: 0.3.0 -> 0.4.0
Date: Sun, 28 Feb 2021 13:38:04 +0000
Message-ID: <114520.rc584296848@nixpkgs.nixlore.dev>
In-Reply-To: <114520.patch.7dda4b853f18@nixpkgs.nixlore.dev>
References: <114520@nixpkgs.nixlore.dev> <114520.patch.7dda4b853f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114520#discussion_r584296848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/sub-batch/default.nix b/pkgs/applications/video/sub-batch/default.nix
> @@ -1,21 +1,29 @@
> [...]
>  
> -  cargoSha256 = "sha256-l+BTF9PGb8bG8QHhNCoBsrsVX8nlRjPlaea1ESFfMW0=";
> +  cargoSha256 = "sha256-cj1htJcUPCeYbP0t15UcMv4WQAG7tUROb97v4rUeMvU=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/sub-batch" --prefix PATH : "${alass}/bin"

```suggestion
    wrapProgram "$out/bin/sub-batch" --prefix PATH : "${lib.makeBinPath [ alass ]}"
```
