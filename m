From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 12:36:33 +0000
Message-ID: <238777.rc1246560885@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1237005579@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1237005579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246560885
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,137 @@
> [...]
> +      description = lib.mdDoc ''
> +        hash configration of the kernel module esdm_es
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [

If there is an issue we should definitely also warn users of it in the NixOS Manual because the manual "recommends" (as in it shows it in the example) `config = mkMerge` https://nixos.org/manual/nixos/stable/#sec-option-definitions-merging
