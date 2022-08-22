From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-cloud-sdk: add support for components
Date: Mon, 22 Aug 2022 09:52:48 +0000
Message-ID: <187793.rc951239799@nixpkgs.nixlore.dev>
In-Reply-To: <187793.patch.48d8b7fe412e@nixpkgs.nixlore.dev>
References: <187793@nixpkgs.nixlore.dev> <187793.patch.48d8b7fe412e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187793#discussion_r951239799
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
> @@ -0,0 +1,175 @@
> [...]
> +  toNixPlatform = arch: os:
> +    let
> +      arch' = builtins.getAttr arch arches;
> +      os' = builtins.getAttr os oses;
> +    in
> +    if (builtins.hasAttr arch arches && builtins.hasAttr os oses)
> +    then "${arch'}-${os'}"
> +    else throw "unsupported architecture '${arch}' and/or os '${os}'";

```suggestion
    let
      arch' = arches.${arch} or (throw "unsupported architecture '${arch}')
      os' = oses.${os} or (throw "unsupported OS '${os}'");
    in
    "${os'}-${arch'}";
```
What do you think of this implementation?
