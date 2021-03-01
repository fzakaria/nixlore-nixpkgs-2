From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: enable tests and fix version output
Date: Mon, 01 Mar 2021 08:01:10 +0000
Message-ID: <113304.rc584507960@nixpkgs.nixlore.dev>
In-Reply-To: <113304.patch.1711e2afd8f3@nixpkgs.nixlore.dev>
References: <113304@nixpkgs.nixlore.dev> <113304.patch.1711e2afd8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113304#discussion_r584507960
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
> @@ -15,18 +16,26 @@ buildGoModule rec {
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-s"
> +    "-w"
> +    "-X github.com/dundee/gdu/v${lib.strings.substring 0 1 version}/build.Version=${version}"

```suggestion
    "-X github.com/dundee/gdu/v${lib.versions.major version}/build.Version=${version}"
```
