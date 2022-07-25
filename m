From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k6: 0.38.3 -> 0.39.0
Date: Mon, 25 Jul 2022 07:35:08 +0000
Message-ID: <182772.rc928556555@nixpkgs.nixlore.dev>
In-Reply-To: <182772.patch.94f3b464eee4@nixpkgs.nixlore.dev>
References: <182772@nixpkgs.nixlore.dev> <182772.patch.94f3b464eee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182772#discussion_r928556555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    doInstallCheck = true;
>    installCheckPhase = ''
>      $out/bin/k6 version | grep ${version} > /dev/null
>    '';
>  
> +  postInstall = ''

To not break cross compilation:

```suggestion
  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
```
