From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: add extraArgs option
Date: Thu, 21 Sep 2023 15:11:20 +0000
Message-ID: <254573.rc1333228816@nixpkgs.nixlore.dev>
In-Reply-To: <254573.patch.cb954c6d5904@nixpkgs.nixlore.dev>
References: <254573@nixpkgs.nixlore.dev> <254573.patch.cb954c6d5904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254573#discussion_r1333228816
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
> @@ -29,6 +29,12 @@ in {
> [...]
>        description = lib.mdDoc "Coredns package to use.";
>      };
> +
> +    extraArgs = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = lib.mdDoc "Extra arguments to pass to coredns.";
> +    };

An example here could be useful, showing the format of flags.

E.g. `example = [ "-dns.port=53" ];`
