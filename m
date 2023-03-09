From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 09:24:35 +0000
Message-ID: <216245.rc1130706773@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130706773
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "howdy";
> +  version = "unstable-2023-02-28";
> +  inherit (data) src;
> +
> +  # fix paths
> +  patches = [ ./howdy.patch ];

Please add an explanation, something like:

```suggestion
  patches = [
    # Change directory with configuration from `/etc` to `/var/lib`, since the service is expected to modify it.
    ./howdy.patch
  ];
```

Also keep the comment inside so the placement is not confusing when more patches are added.
