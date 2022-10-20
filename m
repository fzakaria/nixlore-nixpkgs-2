From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnstake: fix darwin build
Date: Thu, 20 Oct 2022 21:45:45 +0000
Message-ID: <196872.rc1001148141@nixpkgs.nixlore.dev>
In-Reply-To: <196872.patch.f52e769217f7@nixpkgs.nixlore.dev>
References: <196872@nixpkgs.nixlore.dev> <196872.patch.f52e769217f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196872#discussion_r1001148141
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnstake/default.nix b/pkgs/tools/networking/dnstake/default.nix
> @@ -14,7 +15,15 @@ buildGoModule rec {
>      sha256 = "sha256-k6j7DIwK8YAKmEjn8JJO7XBcap9ui6cgUSJG7CeHAAM=";
>    };
>  
> -  vendorSha256 = "sha256-l3IKvcO10C+PVDX962tFWny7eMNC48ATIVqiHjpVH/Y=";
> +  patches = [
> +    # https://github.com/pwnesia/dnstake/pull/36
> +    (fetchpatch {
> +      url = "https://github.com/pwnesia/dnstake/commit/974efbbff4ce26d2f2646ca2ceb1316c131cefbe.patch";

```suggestion
      name = "update-x-sys-fix-darwin.patch";
      url = "https://github.com/pwnesia/dnstake/commit/974efbbff4ce26d2f2646ca2ceb1316c131cefbe.patch";
```
