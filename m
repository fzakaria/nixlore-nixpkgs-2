From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/installer/kexec/kexec-boot.nix: move into nixos/lib, expose `kexec` nixos/release.nix
Date: Thu, 09 Jun 2022 11:05:14 +0000
Message-ID: <177010.rc893368794@nixpkgs.nixlore.dev>
In-Reply-To: <177010.rc893355582@nixpkgs.nixlore.dev>
References: <177010@nixpkgs.nixlore.dev> <177010.rc893355582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177010#discussion_r893368794
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
> @@ -0,0 +1,59 @@
> [...]
> +
> +{
> +  myNetboot = makeKexec {
> +    module = ./path/to/my/config.nix;
> +    inherit system;
> +  };
> +}
> +```

It is still possible to provide a simplified interface, as previously discussed in https://github.com/NixOS/nixpkgs/pull/161253#discussion_r811306610

I've been somewhat critical of it because of eval performance, but the simplicity of such an interface is very much worth it for use cases where the kexec variant isn't evaluated often. https://github.com/NixOS/rfcs/pull/22 would make it a no-brainer.
