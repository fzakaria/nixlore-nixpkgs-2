From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 07:46:54 +0000
Message-ID: <256601.rc1334013499@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334013499
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,658 @@
> [...]
> +    ${cfg.extraConfig}
> +  ''));
> +in
> +{
> +
> +  ###### interface
> +
> +  options = {

I would prefer to use [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-style structured settings option, instead of mirroring each config option of VPP inside the NixOS module. This is because a lot of individual NixOS option impact evaluation performance, and also have to be maintained with new VPP versions.
