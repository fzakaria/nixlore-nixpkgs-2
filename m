From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Mon, 11 Oct 2021 11:16:08 +0000
Message-ID: <141115.rc726022996@nixpkgs.nixlore.dev>
In-Reply-To: <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev> <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#discussion_r726022996
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -161,6 +171,10 @@ in {
>          assertion = config.security.polkit.enable;
>          message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
>        }
> +      {
> +        assertion = cfg.qemuOvmfPackage ? fd;

The following condition would be more correct, since we wouldn't confuse an unfortunately-named `passthru` attribute with an output.

```suggestion
        assertion = builtins.elem "fd" cfg.qemuOvmfPackage.outputs;
```

Another option would be to use `lib.getOutput "fd"` below which silently falls back to the default output. This would be useful if we want to support passing in a derivation which just consists of the `fd` output so to say (not sure if this ever would happen?).
