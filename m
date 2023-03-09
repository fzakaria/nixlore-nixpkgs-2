From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 09:11:13 +0000
Message-ID: <216245.rc1130690924@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130690924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/linux-enable-ir-emitter/default.nix b/pkgs/applications/system/linux-enable-ir-emitter/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    rev = version;
> +    hash = "sha256-Dv1ukn2TkXfBk1vc+6Uq7tw8WwCAfIcKl13BoOifz+Q=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config makeWrapper ];
> +  buildInputs = [ python3 opencv ];
> +
> +  patches = [ ./remove-boot-set.patch ];

```suggestion
  patches = [
    # Prevent `linux-enable-ir-emitter configure` from trying to enable systemd service, NixOS manages those declaratively.
    ./remove-boot-set.patch
  ];
```
