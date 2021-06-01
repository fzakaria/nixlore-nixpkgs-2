From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: improve zfs support
Date: Tue, 01 Jun 2021 15:56:57 +0000
Message-ID: <125169.rc643237494@nixpkgs.nixlore.dev>
In-Reply-To: <125169.patch.f2e4cb7f20bc@nixpkgs.nixlore.dev>
References: <125169@nixpkgs.nixlore.dev> <125169.patch.f2e4cb7f20bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125169#discussion_r643237494
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -13,10 +15,21 @@ in
>  
>      configFile = lib.mkOption {
>        default = null;
> -      description = "path to containerd config file";
> +      description = ''
> +       Path to containerd config file.
> +       Setting this option will override any configuration applied by the settings option.

Since this leaves room for user error, having `settings` set, I opine we don't need `configFile` other than for back-compat. Hence, maybe a deprecation + warning is in order?

I don't think there is a good way to continue to support both config formats (into eternity).
