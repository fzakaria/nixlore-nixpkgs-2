From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 09 Jun 2022 11:09:58 +0000
Message-ID: <161253.rc893372671@nixpkgs.nixlore.dev>
In-Reply-To: <161253.rc811306610@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.rc811306610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r893372671
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/kexec/kexec-boot.nix b/nixos/modules/installer/kexec/kexec-boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +{ pkgs
> +, modulesPath
> +, config
> +, ...
> +}:
> +{
> +  imports = [
> +    (modulesPath + "/installer/netboot/netboot-minimal.nix")

I've been somewhat critical of this because of eval performance, but the simplicity of such an interface is very much worth it for use cases where the kexec variant isn't evaluated often. https://github.com/NixOS/rfcs/pull/22 would make it a no-brainer.

I think we could add such an interface by reusing applying the both modules in the kexec variant.
 - kexec-only use cases can keep using the current method
 - use cases where the kexec variant is only evaluated once benefit from the improved UX
 - use cases where both the kexec variant and the regular config are always needed simultaneously in the same evaluator invocation also benefit from the improved UX
 - the documentation can be simplified. Improving the performance of kexec-only invocations can be a side note with 1 example that most users can skip
