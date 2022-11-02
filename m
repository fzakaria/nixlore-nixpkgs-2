From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: disallow relative paths
Date: Wed, 02 Nov 2022 22:47:11 +0000
Message-ID: <199077.rc1012359718@nixpkgs.nixlore.dev>
In-Reply-To: <199077.rc1012138624@nixpkgs.nixlore.dev>
References: <199077@nixpkgs.nixlore.dev> <199077.rc1012138624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199077#discussion_r1012359718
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

> It is a breaking change but I doubt that anyone who wanted to use `/foo` used a relative path

The problem is we don't know. We can't assume nobody uses a feature, even if it's a misfeature. Even if we don't get any reports from users about it breaking, there could be a lot of users we never ever hear from that get frustrated.

Note however that breaking changes are only frustrating if they're silent. If we properly deprecate something, we can do breaking changes smoothly. This should always be preferred over silent breakages whenever possible.

In this case, if we wanted to require `path` to be absolute it would look like this:
- Warn when a relative path is passed, instructing the user to convert it to an absolute path by adding a `/` in front
- Wait at least one release, after which the warning can be turned into an error
- Wait at least one release, ideally more, before the error message is removed. At that point we may introduce relative paths again.

Assuming people update to every release, nobody will have a bad time like that.

Of course, another way of specifying the relative path could also be introduced if that's worthwhile, like a `relativePath` option, which could be used in the transition period of the above. This would be overkill here imo, but it's good to think about these things.
