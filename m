From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chezmoi: 2.27.2 -> 2.28.0
Date: Mon, 05 Dec 2022 14:38:06 +0000
Message-ID: <204596.rc1039681819@nixpkgs.nixlore.dev>
In-Reply-To: <204596.patch.fa5ee424e499@nixpkgs.nixlore.dev>
References: <204596@nixpkgs.nixlore.dev> <204596.patch.fa5ee424e499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204596#discussion_r1039681819
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chezmoi/default.nix b/pkgs/tools/misc/chezmoi/default.nix
> @@ -7,31 +11,37 @@ buildGoModule rec {
> [...]
> +  subPackages = [ "." ];
>  
>    ldflags = [
> -    "-s" "-w" "-X main.version=${version}" "-X main.builtBy=nixpkgs"
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.builtBy=nixpkgs"

```suggestion
    "-X=main.version=${version}"
    "-X=main.builtBy=nixpkgs"
```
