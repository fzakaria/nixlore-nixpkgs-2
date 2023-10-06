From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: add extraArgs option
Date: Fri, 06 Oct 2023 15:42:19 +0000
Message-ID: <257415.rc1348892699@nixpkgs.nixlore.dev>
In-Reply-To: <257415.patch.3fc4ecafeb37@nixpkgs.nixlore.dev>
References: <257415@nixpkgs.nixlore.dev> <257415.patch.3fc4ecafeb37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257415#discussion_r1348892699
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -121,6 +121,13 @@ in
>          restarted. Keys are stored at ${keysPath}.
>        '');
>  
> +      extraArgs = mkOption {
> +        type = listOf str;
> +        default = [ ];
> +        example = [ "-loglevel info" ];

Is this correct after `escapeShellArgs` is used?  Should it be `[ "-loglevel" "info" ]` like the one used in the nixos test?
