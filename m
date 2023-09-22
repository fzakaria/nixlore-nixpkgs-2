From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dagger: 0.8.4 -> 0.8.7
Date: Fri, 22 Sep 2023 07:58:21 +0000
Message-ID: <256592.rc1334025699@nixpkgs.nixlore.dev>
In-Reply-To: <256592.patch.19f57f4ebd1f@nixpkgs.nixlore.dev>
References: <256592@nixpkgs.nixlore.dev> <256592.patch.19f57f4ebd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256592#discussion_r1334025699
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/dagger/default.nix b/pkgs/development/tools/continuous-integration/dagger/default.nix
> @@ -20,6 +20,15 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X github.com/dagger/dagger/engine.Version=${version}" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
