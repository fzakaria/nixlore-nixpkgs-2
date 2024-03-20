From: "tarantoj" <tarantoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add stremio service
Date: Wed, 20 Mar 2024 07:32:59 +0000
Message-ID: <244595.rc1531617095@nixpkgs.nixlore.dev>
In-Reply-To: <244595.patch.52bb6d0f6e02@nixpkgs.nixlore.dev>
References: <244595@nixpkgs.nixlore.dev> <244595.patch.52bb6d0f6e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244595#discussion_r1531617095
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/stremio-service/default.nix b/pkgs/applications/video/stremio-service/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      cp -R ./* $out/
> +      ls -al $out/resources/bin/linux/
> +      cp ${server-js} $out/resources/bin/linux/server.js
> +      ls -al $out/resources/bin/linux/
> +    '';
> +  };
> +
> +  cargoBuildFeatures = [ "offline-build" "bundled" ];

```suggestion
  buildFeatures = [ "offline-build" "bundled" ];
```

this got it working for me, see "Cargo features" https://nixos.org/manual/nixpkgs/stable/#compiling-rust-applications-with-cargo
