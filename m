From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Wed, 27 Dec 2023 07:33:54 +0000
Message-ID: <241247.rc1436810877@nixpkgs.nixlore.dev>
In-Reply-To: <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev> <241247.patch.9f32ad8ff84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#discussion_r1436810877
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -251,6 +251,16 @@ in
> [...]
>        };
> +
> +      webHome = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "pkgs.flood-for-transmission";
> +        description = lib.mdDoc ''
> +          Used as the value of `TRANSMISSION_WEB_HOME` if not `null`.

Here's a bit better and more informative documentation:

```suggestion
          If not `null`, sets the value of the `TRANSMISSION_WEB_HOME`
          environment variable used by the service. Useful for overriding
          the web interface files, without overriding the transmission
          package and thus requiring rebuilding it locally. Use this if
          you want to use the web interface provided by
          `pkgs.flood-for-transmission`.
```

Perhaps you could even modify the last sentence suggested above to write exactly how to use the package with this option? I mean, is it simply:

```nix
services.transmission.webHome = pkgs.flood-for-transmission;
```

Or is it:

```nix
services.transmission.webHome = "${pkgs.flood-for-transmission}/public";
```

Or something alike?
