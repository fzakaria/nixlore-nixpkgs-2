From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 20:50:45 +0000
Message-ID: <148186.rc761455586@nixpkgs.nixlore.dev>
In-Reply-To: <148186.r821995352@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.r821995352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761455586
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,57 @@
> [...]
> +        '';
> +      };
> +      additionalImageSpace = mkOption {
> +        type = types.int;
> +        default = 512;
> +        example = 1024;
> +        description = ''
> +          Additional disk space in MiB to be added to the image if <literal>virtualisation.qcow.baseImageSize</literal> is set to <literal>auto</literal>.

Where does this space end up? I would guess in the root filesystem _partition_; is that correct?
It seems likely that filesystem metadata overhead eats away a bit of the space, so it seems best to be specific about what's what.
