From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Thu, 03 Nov 2022 00:44:00 +0000
Message-ID: <199077.rc1012408639@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012408639
X-GitHub-Login: dotlambda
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

> The problem is we don't know. We can't assume nobody uses a feature, even if it's a misfeature. Even if we don't get any reports from users about it breaking, there could be a lot of users we never ever hear from that get frustrated.

I think we all agree that the likelihood of anyone using this is negligable. That's why I think a changelog entry should be enough.

> Note however that breaking changes are only frustrating if they're silent. If we properly deprecate something, we can do breaking changes smoothly. This should always be preferred over silent breakages whenever possible.

The change wouldn't happen silently. We'd put it in the breaking changes section of the changelog. Its existence shows that breaking changes do happen once in a while and people know they are supposed to read the changelog.
