From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: Make all nixosSystems overridable
Date: Tue, 27 Oct 2020 00:38:40 +0000
Message-ID: <101475.rc512349231@nixpkgs.nixlore.dev>
In-Reply-To: <101475.patch.64c7598598fd@nixpkgs.nixlore.dev>
References: <101475@nixpkgs.nixlore.dev> <101475.patch.64c7598598fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101475#discussion_r512349231
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -25,7 +25,7 @@
>      in
>      {
>        lib = lib.extend (final: prev: {
> -        nixosSystem = { modules, ... } @ args:
> +        nixosSystem = final.makeOverridable ({ modules, ... } @ args:

Do we really need more and more complexity in the flake.nix? Shouldn't we have everything you need in nixpkgs already? I guess your change is reasonable but it just made me look at this file for the first time.

The whole complexity below is probably already present elsewhere in the repo. Is there a reason for not using that?
