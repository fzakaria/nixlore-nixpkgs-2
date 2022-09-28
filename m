From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Wed, 28 Sep 2022 13:01:38 +0000
Message-ID: <189807.rc982376225@nixpkgs.nixlore.dev>
In-Reply-To: <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.patch.cde1b1b3d078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r982376225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  patches = [
> +    # Fixes the permissions of the database being not set correctly
> +    # See https://github.com/louislam/uptime-kuma/pull/2119
> +    ./fix-database-permissions.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace server/ping-lite.js --replace "/bin/ping" "${iputils}/bin/ping" \

```suggestion
    substituteInPlace server/ping-lite.js \
      --replace "/bin/ping" "${iputils}/bin/ping" \
```
