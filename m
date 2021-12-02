From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 20:41:02 +0000
Message-ID: <148186.rc761449582@nixpkgs.nixlore.dev>
In-Reply-To: <148186.r821995352@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev> <148186.r821995352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#discussion_r761449582
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qcow.nix b/nixos/modules/virtualisation/qcow.nix
> @@ -0,0 +1,57 @@
> [...]
> +          Type of partition table to use for the image, available options are <literal>legacy</literal>, <literal>efi</literal>, <literal>legacy+gpt</literal>, <literal>hybrid</literal> or <literal>none</literal>. For additional information about each option: <link>https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L32</link>.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = {
> +    system.build.qcow = import ../../lib/make-disk-image.nix {

`system.build` was a mistake. It's a mess of undocumented quasi-options. I'd like this to be a proper option with `readOnly = true`. How about `virtualisation.image.file`?

(`image`: see other comment)
