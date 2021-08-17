From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.ply: 1.0.beta1-9e810b1 -> 2.1.1
Date: Tue, 17 Aug 2021 07:44:07 +0000
Message-ID: <134266.rc690118972@nixpkgs.nixlore.dev>
In-Reply-To: <134266.patch.637bb5d08591@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev> <134266.patch.637bb5d08591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266#discussion_r690118972
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
> @@ -34,9 +32,10 @@ in stdenv.mkDerivation {
> [...]
>  
>    meta = with lib; {
> -    description = "dynamic Tracing in Linux";
> +    description = "Dynamic tracing in Linux";
>      homepage = "https://wkz.github.io/ply/";
>      license = [ licenses.gpl2 ];
>      maintainers = with maintainers; [ mic92 mbbx6spp ];
> +    broken = lib.versionAtLeast kernel.version "4.0";

Should it not be the other way around?

```suggestion
    broken = lib.versionOlder kernel.version "4.0";
```
