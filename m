From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: hooks support
Date: Tue, 16 May 2023 16:42:13 +0000
Message-ID: <232250.rc1195434354@nixpkgs.nixlore.dev>
In-Reply-To: <232250.patch.9617d41ab1c7@nixpkgs.nixlore.dev>
References: <232250@nixpkgs.nixlore.dev> <232250.patch.9617d41ab1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232250#discussion_r1195434354
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -129,6 +129,60 @@ let
> [...]
> +
> +  hooksModule = types.submodule {
> +    options = {
> +      daemon = mkOption {
> +        type = types.attrsOf types.str;
> +        default = {};
> +        description = lib.mdDoc ''
> +          Hook that will be placed under $SYSCONFDIR/libvirt/hooks/daemon

```suggestion
          Hook that will be placed under $SYSCONFDIR/libvirt/hooks/daemon.d/
```
