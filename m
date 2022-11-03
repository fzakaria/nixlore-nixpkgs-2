From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Thu, 03 Nov 2022 01:06:57 +0000
Message-ID: <199077.rc1012415527@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012415527
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -216,7 +216,9 @@ in {
>                default = name;
>                description = lib.mdDoc ''
>                  The path to the folder which should be shared.
> -              '';
> +                If it is not an absolute path, it is relative to
> +                [dataDir](#opt-services.syncthing.dataDir).
> +              '';  # because the working directory is set to `dataDir`

> I think we all agree that the likelihood of anyone using this is negligable.

Never underestimate the amount of hacks people are willing to deal with. Yes, this might be a case where it's safe, but who knows? Unless we have some clear evidence that actually nobody is using it, we should not make such assumptions.

Honestly I don't care about this particular case, but I've been bitten by so many small backwards incompatible changes to NixOS in the past that broke my setup silently (not just NixOS, upstream as well). Due to the way NixOS works, we often have the capability to deprecate things properly, so whenever possible we should go for that and make it the norm. I want to live in a world where I can update my NixOS system and be 100% sure that everything that worked before continues working.

> The change wouldn't happen silently. We'd put it in the breaking changes section of the changelog.

That is effectively a silent breakage because nobody reads through all the release notes and makes sure their config isn't affected by it.
